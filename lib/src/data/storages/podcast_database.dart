import 'package:jplayer/src/data/storages/download_database.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:sqflite/sqflite.dart';

/// A feed subscribed on this device (server-side channels live on the server).
typedef LocalPodcastFeed = ({
  String url,
  String title,
  String? description,
  Uri? imageUrl,
  DateTime addedAt,
});

class PodcastDatabase {
  PodcastDatabase(this._owner, {this.userId});

  static const _feeds = 'PodcastFeeds';
  static const _progress = 'PodcastProgress';
  static const _listens = 'PodcastListens';

  final DownloadDatabase _owner;
  final String? userId;

  Future<Database> get _database => _owner.database;

  String get _serverId => _owner.serverId;

  Future<void> saveFeed(LocalPodcastFeed feed) async {
    final userId = this.userId;
    if (userId == null) return;
    final db = await _database;
    await db.insert(_feeds, {
      'ServerId': _serverId,
      'UserId': userId,
      'FeedUrl': feed.url,
      'Title': feed.title,
      'Description': feed.description,
      'ImageUrl': feed.imageUrl?.toString(),
      'AddedAt': feed.addedAt.toUtc().millisecondsSinceEpoch,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<LocalPodcastFeed>> feeds() async {
    final userId = this.userId;
    if (userId == null) return const [];
    final db = await _database;
    final rows = await db.query(
      _feeds,
      where: 'ServerId = ? AND UserId = ?',
      whereArgs: [_serverId, userId],
      orderBy: 'Title COLLATE NOCASE ASC',
    );
    return [
      for (final row in rows)
        (
          url: row['FeedUrl']! as String,
          title: row['Title']! as String,
          description: row['Description'] as String?,
          imageUrl: Uri.tryParse((row['ImageUrl'] as String?) ?? ''),
          addedAt: DateTime.fromMillisecondsSinceEpoch(
            row['AddedAt']! as int,
            isUtc: true,
          ),
        ),
    ];
  }

  /// Removes the feed and every position saved for its episodes.
  Future<void> deleteFeed(String url) async {
    final userId = this.userId;
    if (userId == null) return;
    final db = await _database;
    await db.delete(
      _feeds,
      where: 'ServerId = ? AND UserId = ? AND FeedUrl = ?',
      whereArgs: [_serverId, userId, url],
    );
    await db.delete(
      _progress,
      where: 'ServerId = ? AND UserId = ? AND ChannelKey = ?',
      whereArgs: [_serverId, userId, url],
    );
  }

  Future<void> saveProgress(PodcastProgress progress) async {
    final userId = this.userId;
    if (userId == null) return;
    final db = await _database;
    await db.insert(_progress, {
      'ServerId': _serverId,
      'UserId': userId,
      'EpisodeKey': progress.episodeId,
      'ChannelKey': progress.channelId,
      'PositionMs': progress.position.inMilliseconds,
      'DurationMs': progress.duration.inMilliseconds,
      'Played': progress.played ? 1 : 0,
      'UpdatedAt': progress.updatedAt.toUtc().millisecondsSinceEpoch,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<Map<String, PodcastProgress>> allProgress() async {
    final userId = this.userId;
    if (userId == null) return const {};
    final db = await _database;
    final rows = await db.query(
      _progress,
      where: 'ServerId = ? AND UserId = ?',
      whereArgs: [_serverId, userId],
    );
    return {
      for (final row in rows)
        row['EpisodeKey']! as String: PodcastProgress(
          episodeId: row['EpisodeKey']! as String,
          channelId: row['ChannelKey']! as String,
          position: Duration(milliseconds: row['PositionMs']! as int),
          duration: Duration(milliseconds: row['DurationMs']! as int),
          played: (row['Played']! as int) == 1,
          updatedAt: DateTime.fromMillisecondsSinceEpoch(
            row['UpdatedAt']! as int,
            isUtc: true,
          ),
        ),
    };
  }

  /// Adds [listened] to the hour [at] falls in, for one episode.
  Future<void> addListen(PodcastListen listen) async {
    final userId = this.userId;
    if (userId == null || listen.listened <= Duration.zero) return;
    final db = await _database;
    final at = listen.at.toUtc();
    final hour = DateTime.utc(at.year, at.month, at.day, at.hour);
    await db.transaction((txn) async {
      final changed = await txn.rawUpdate(
        'UPDATE $_listens SET ListenedMs = ListenedMs + ?, EpisodeTitle = ?, '
        'ChannelTitle = ? WHERE ServerId = ? AND UserId = ? AND '
        'EpisodeKey = ? AND HourStart = ?',
        [
          listen.listened.inMilliseconds,
          listen.episodeTitle,
          listen.channelTitle,
          _serverId,
          userId,
          listen.episodeId,
          hour.millisecondsSinceEpoch,
        ],
      );
      if (changed > 0) return;
      await txn.insert(_listens, {
        'ServerId': _serverId,
        'UserId': userId,
        'EpisodeKey': listen.episodeId,
        'ChannelKey': listen.channelId,
        'EpisodeTitle': listen.episodeTitle,
        'ChannelTitle': listen.channelTitle,
        'HourStart': hour.millisecondsSinceEpoch,
        'ListenedMs': listen.listened.inMilliseconds,
      });
    });
  }

  Future<List<PodcastListen>> listens() async {
    final userId = this.userId;
    if (userId == null) return const [];
    final db = await _database;
    final rows = await db.query(
      _listens,
      where: 'ServerId = ? AND UserId = ?',
      whereArgs: [_serverId, userId],
      orderBy: 'HourStart ASC',
    );
    return [
      for (final row in rows)
        PodcastListen(
          episodeId: row['EpisodeKey']! as String,
          channelId: row['ChannelKey']! as String,
          episodeTitle: row['EpisodeTitle']! as String,
          channelTitle: row['ChannelTitle']! as String,
          at: DateTime.fromMillisecondsSinceEpoch(
            row['HourStart']! as int,
            isUtc: true,
          ),
          listened: Duration(milliseconds: row['ListenedMs']! as int),
        ),
    ];
  }

  Future<void> deleteForUser() async {
    final userId = this.userId;
    if (userId == null) return;
    final db = await _database;
    for (final table in [_feeds, _progress, _listens]) {
      await db.delete(
        table,
        where: 'ServerId = ? AND UserId = ?',
        whereArgs: [_serverId, userId],
      );
    }
  }

  Future<void> deleteAll() async {
    final db = await _database;
    for (final table in [_feeds, _progress, _listens]) {
      await db.delete(table, where: 'ServerId = ?', whereArgs: [_serverId]);
    }
  }
}
