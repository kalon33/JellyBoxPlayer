import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/src/core/downloads/download_paths.dart';
import 'package:jplayer/src/data/storages/download_database.dart';
import 'package:jplayer/src/data/storages/stats_backup.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();

  late Directory tmp;

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('stats_backup_test');
    DownloadPaths.root = p.join(tmp.path, 'music');
  });

  tearDown(() async {
    DownloadPaths.root = null;
    await tmp.delete(recursive: true);
  });

  Future<Database> emptyDatabase([String? path]) async {
    // A file, not in-memory: sqflite_common_ffi hands every open of
    // inMemoryDatabasePath the same database, which already holds the rows
    // the import is supposed to bring back.
    final db = await databaseFactoryFfi.openDatabase(
      path ?? p.join(tmp.path, 'db.db'),
    );
    for (final file in const [
      'song_plays_v11.sql',
      'played_songs_v12.sql',
      'podcasts_v23.sql',
      'podcast_progress_v23.sql',
      'podcast_listens_v24.sql',
    ]) {
      await db.execute(File('assets/db/migrations/$file').readAsStringSync());
    }
    return db;
  }

  DownloadDatabase ownerOf(Database db) =>
      DownloadDatabase(serverId: 's', userId: 'u', db: db);

  Future<int> countOf(Database db, String table) async {
    final rows = await db.rawQuery('SELECT COUNT(*) FROM $table');
    return rows.first.values.first as int;
  }

  test('exports statistics and restores them into an empty database',
      () async {
    final db = await emptyDatabase('first.db');
    addTearDown(db.close);
    await db.insert('SongPlays', {
      'ServerId': 's',
      'UserId': 'u',
      'SongId': 'song-1',
      'PlayedAt': 1700000000000,
      'Source': 'local',
    });
    await db.insert('PodcastListens', {
      'ServerId': 's',
      'UserId': 'u',
      'EpisodeKey': 'ep-1',
      'ChannelKey': 'c1',
      'EpisodeTitle': 'Episode',
      'ChannelTitle': 'Show',
      'HourStart': 1700000000000,
      'ListenedMs': 60000,
    });

    final store = StatsBackupStore(ownerOf(db));
    await store.export();

    // The backup sits next to the downloads folder, not inside it.
    final backup = File(p.join(tmp.path, StatsBackupStore.fileName));
    expect(await backup.exists(), isTrue);

    final restored = await emptyDatabase('restored.db');
    addTearDown(restored.close);
    final empty = StatsBackupStore(ownerOf(restored));
    expect(await empty.importIfEmpty(), isTrue);
    expect(await countOf(restored, 'SongPlays'), 1);
    expect(await countOf(restored, 'PodcastListens'), 1);
  });

  test('does not import when the database already has statistics', () async {
    final db = await emptyDatabase('already-has.db');
    addTearDown(db.close);
    await db.insert('SongPlays', {
      'ServerId': 's',
      'UserId': 'u',
      'SongId': 'song-1',
      'PlayedAt': 1700000000000,
      'Source': 'local',
    });
    final store = StatsBackupStore(ownerOf(db));
    expect(await store.importIfEmpty(), isFalse);
  });
}
