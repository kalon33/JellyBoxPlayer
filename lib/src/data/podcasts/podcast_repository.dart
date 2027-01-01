import 'package:jplayer/src/l10n/intl_message.dart';
import 'package:dio/dio.dart';
import 'package:jplayer/src/data/backend/subsonic/subsonic_podcasts.dart';
import 'package:jplayer/src/data/podcasts/podcast_rss_parser.dart';
import 'package:jplayer/src/data/storages/podcast_database.dart';
import 'package:jplayer/src/domain/models/models.dart';

/// Normalises what a user typed into a feed address: adds a scheme, maps
/// `feed://` and `podcast://` to https, and rejects anything that is not an
/// http(s) URL with a host.
Uri? normalizeFeedUrl(String input) {
  var text = input.trim();
  if (text.isEmpty) return null;
  final lower = text.toLowerCase();
  for (final scheme in const ['feed://', 'podcast://', 'pcast://']) {
    if (lower.startsWith(scheme)) {
      text = 'https://${text.substring(scheme.length)}';
      break;
    }
  }
  if (!text.contains('://')) text = 'https://$text';
  final uri = Uri.tryParse(text);
  if (uri == null || !(uri.isScheme('http') || uri.isScheme('https'))) {
    return null;
  }
  return uri.host.contains('.') || uri.host == 'localhost' ? uri : null;
}

class PodcastFeedFetcher {
  PodcastFeedFetcher([Dio? dio])
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 30),
              responseType: ResponseType.plain,
              headers: {
                'Accept': 'application/rss+xml, application/xml, text/xml, */*',
                'User-Agent': 'JellyBox',
              },
            ),
          );

  final Dio _dio;

  Future<ParsedPodcastFeed> fetch(String url) async {
    try {
      final response = await _dio.get<String>(url);
      return parsePodcastFeed(response.data ?? '', feedUrl: url);
    } on DioException catch (error) {
      final status = error.response?.statusCode;
      throw PodcastFeedException(
        status == null
            ? tr(
                'Could not reach the feed. Check the address and your '
                'connection.',
              )
            : tr('The feed server answered HTTP {status}.', {'status': status}),
      );
    }
  }
}

/// Subscriptions from both places a podcast can live: the server (when it
/// implements the OpenSubsonic podcast endpoints) and this device.
class PodcastRepository {
  PodcastRepository({
    required PodcastDatabase database,
    required PodcastFeedFetcher fetcher,
    SubsonicPodcasts? server,
  }) : _database = database,
       _fetcher = fetcher,
       _server = server;

  final PodcastDatabase _database;
  final PodcastFeedFetcher _fetcher;
  final SubsonicPodcasts? _server;

  /// Whether the connected server speaks the Subsonic API at all.
  bool get hasServerApi => _server != null;

  /// False when the server is not a Subsonic one, or is one that lacks
  /// podcast support (Navidrome).
  Future<bool> serverSupported() async {
    final server = _server;
    if (server == null) return false;
    try {
      return await server.supported();
    } on DioException {
      return false;
    }
  }

  /// Whether the account may change the server's podcasts. Local feeds are
  /// always allowed.
  Future<bool> canManageServer() async {
    final server = _server;
    if (server == null || !await serverSupported()) return false;
    return server.canManage();
  }

  Future<void> _requireManage() async {
    if (!await canManageServer()) {
      throw PodcastFeedException(tr('Only server administrators can do that.'));
    }
  }

  Future<List<PodcastChannel>> subscriptions() async {
    final server = _server;
    final serverChannels = server != null && await serverSupported()
        ? await server.channels()
        : const <PodcastChannel>[];
    final local = [
      for (final feed in await _database.feeds())
        PodcastChannel(
          id: feed.url,
          title: feed.title,
          origin: PodcastOrigin.local,
          url: feed.url,
          description: feed.description,
          imageUrl: feed.imageUrl,
        ),
    ];
    return [...serverChannels, ...local]
      ..sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
  }

  /// [channel] with its episodes loaded.
  Future<PodcastChannel> withEpisodes(PodcastChannel channel) async {
    if (channel.origin == PodcastOrigin.server) {
      final loaded = await _server?.channel(channel.id);
      return loaded ?? channel;
    }
    final feed = await _fetcher.fetch(channel.id);
    return channel.withEpisodes(feed.episodes);
  }

  /// Newest episodes across every subscription.
  Future<List<PodcastEpisode>> newest({int count = 15}) async {
    final episodes = <PodcastEpisode>[];
    final server = _server;
    if (server != null && await serverSupported()) {
      try {
        episodes.addAll(await server.newest(count: count));
      } on DioException {
        // The server list is a convenience; local feeds still show.
      }
    }
    final feeds = await _database.feeds();
    final loaded = await Future.wait([
      for (final feed in feeds)
        _fetcher
            .fetch(feed.url)
            .then<List<PodcastEpisode>>(
              (parsed) => parsed.episodes.take(5).toList(),
            )
            .catchError((Object _) => <PodcastEpisode>[]),
    ]);
    episodes.addAll(loaded.expand((list) => list));
    episodes.sort(
      (a, b) => (b.publishedAt ?? DateTime.fromMillisecondsSinceEpoch(0))
          .compareTo(a.publishedAt ?? DateTime.fromMillisecondsSinceEpoch(0)),
    );
    return episodes.take(count).toList();
  }

  /// Adds the feed on the server when [onServer], otherwise on this device
  /// (after checking that it parses).
  Future<void> add(Uri feedUrl, {required bool onServer}) async {
    if (onServer) {
      final server = _server;
      if (server == null || !await serverSupported()) {
        throw PodcastFeedException(tr('This server does not manage podcasts.'));
      }
      await _requireManage();
      await server.add(feedUrl.toString());
      return;
    }
    final url = feedUrl.toString();
    final feed = await _fetcher.fetch(url);
    await _database.saveFeed((
      url: url,
      title: feed.title,
      description: feed.description,
      imageUrl: feed.imageUrl,
      addedAt: DateTime.now(),
    ));
  }

  Future<void> remove(PodcastChannel channel) async {
    if (channel.origin == PodcastOrigin.local) {
      await _database.deleteFeed(channel.id);
    } else {
      await _requireManage();
      await _server!.remove(channel.id);
    }
  }

  /// Asks the server to re-read its feeds. Local feeds are read on demand.
  Future<void> refreshServer() async {
    if (_server != null && await canManageServer()) await _server.refresh();
  }

  Future<void> download(PodcastEpisode episode) async =>
      _requireManage().then((_) => _server!.download(episode.id));

  Future<void> deleteDownload(PodcastEpisode episode) async =>
      _requireManage().then((_) => _server!.deleteDownload(episode.id));

  Future<Map<String, PodcastProgress>> progress() => _database.allProgress();

  Future<List<PodcastListen>> listens() => _database.listens();

  Future<void> addListen(PodcastListen listen) => _database.addListen(listen);

  Future<void> saveProgress(PodcastProgress progress) =>
      _database.saveProgress(progress);

  Future<Map<String, ({Duration position, DateTime? changed})>>
  serverBookmarks() async {
    final server = _server;
    if (server == null || !await serverSupported()) return const {};
    try {
      return await server.bookmarks();
    } on DioException {
      return const {};
    }
  }

  Future<void> saveServerBookmark(String streamId, Duration position) async {
    final server = _server;
    if (server == null || !await serverSupported()) return;
    try {
      await server.saveBookmark(streamId, position);
    } on DioException {
      // Best effort: the position is also stored locally.
    }
  }

  Future<void> clearServerBookmark(String streamId) async {
    final server = _server;
    if (server == null || !await serverSupported()) return;
    try {
      await server.clearBookmark(streamId);
    } on DioException {
      // Best effort.
    }
  }

  /// Records on the server that the episode was listened to, so its played
  /// state follows the account instead of this device.
  Future<void> markPlayedOnServer(PodcastEpisode episode) async {
    final server = _server;
    final streamId = episode.streamId;
    if (server == null || streamId == null) return;
    if (!await serverSupported()) return;
    try {
      await server.scrobble(streamId);
    } on DioException {
      // Best effort: the local flag still marks it played.
    }
  }

  /// Clears the server-side played flag, so the unmarked state follows the
  /// account like the played one.
  Future<void> markUnplayedOnServer(PodcastEpisode episode) async {
    final server = _server;
    final streamId = episode.streamId;
    if (server == null || streamId == null) return;
    if (!await serverSupported()) return;
    try {
      await server.markUnplayed(streamId);
    } on DioException {
      // Best effort: the local flag still marks it unplayed.
    }
  }
}
