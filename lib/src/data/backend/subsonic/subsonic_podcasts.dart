import 'package:dio/dio.dart';
import 'package:jplayer/src/data/api/subsonic/subsonic_api.dart';
import 'package:jplayer/src/data/backend/subsonic/mappers/subsonic_podcast_mapper.dart';
import 'package:jplayer/src/domain/models/models.dart';

/// OpenSubsonic podcast endpoints (`getPodcasts`, `createPodcastChannel`, …)
/// and the bookmark endpoints used to keep the playback position on the
/// server.
class SubsonicPodcasts {
  SubsonicPodcasts(this._api);

  final SubsonicApi _api;

  bool? _supported;
  bool? _canManage;

  /// Whether this account may add, remove, refresh and download podcasts on
  /// the server: the Subsonic `adminRole` or `podcastRole` of `getUser`.
  /// When the roles cannot be read the server is left to decide (true).
  Future<bool> canManage() async {
    final cached = _canManage;
    if (cached != null) return cached;
    final username = _api.credentials?.username;
    if (username == null) return true;
    try {
      final user = await _api.getUser(username);
      return _canManage =
          user['adminRole'] == true || user['podcastRole'] == true;
    } on DioException {
      return true;
    }
  }

  Uri? _image(String id) => _api.coverArtUri(id, size: 420);

  /// Whether the server implements the podcast endpoints. Upstream Navidrome
  /// answers 501; the podcast fork answers a generic error until a podcast
  /// plugin is configured. Network failures
  /// propagate: they say nothing about support and must not be cached.
  Future<bool> supported() async {
    final cached = _supported;
    if (cached != null) return cached;
    try {
      await _api.getPodcasts(includeEpisodes: false);
      return _supported = true;
    } on DioException catch (error) {
      if (isUnsupported(error)) return _supported = false;
      rethrow;
    }
  }

  /// Visible for tests.
  static bool isUnsupported(DioException error) {
    final status = error.response?.statusCode;
    if (status == 501 || status == 404 || status == 405) return true;
    if (status != 500) return false;
    final message = '${error.response?.statusMessage}'.toLowerCase();
    // Navidrome with podcast support but no provider plugin configured
    // answers a generic Subsonic error: "Podcast support requires a podcast
    // plugin to be configured".
    return message.contains('not implemented') ||
        message.contains('not supported') ||
        message.contains('podcast plugin') ||
        message.contains('podcast support');
  }

  Future<List<PodcastChannel>> channels({bool includeEpisodes = false}) async =>
      subsonicPodcastChannels(
        await _api.getPodcasts(includeEpisodes: includeEpisodes),
        image: _image,
      );

  Future<PodcastChannel?> channel(String id) async {
    final channels = subsonicPodcastChannels(
      await _api.getPodcasts(id: id),
      image: _image,
    );
    return channels.isEmpty ? null : channels.first;
  }

  Future<List<PodcastEpisode>> newest({int count = 20}) async =>
      subsonicNewestEpisodes(
        await _api.getNewestPodcasts(count: count),
        image: _image,
      );

  Future<void> add(String feedUrl) => _api.createPodcastChannel(feedUrl);

  Future<void> remove(String channelId) => _api.deletePodcastChannel(channelId);

  Future<void> refresh() => _api.refreshPodcasts();

  Future<void> download(String episodeId) =>
      _api.downloadPodcastEpisode(episodeId);

  Future<void> deleteDownload(String episodeId) =>
      _api.deletePodcastEpisode(episodeId);

  /// Server-side resume positions, keyed by the episode's stream id.
  Future<Map<String, ({Duration position, DateTime? changed})>>
  bookmarks() async => subsonicBookmarks(await _api.getBookmarks());

  Future<void> saveBookmark(String streamId, Duration position) => _api
      .createBookmark(id: streamId, position: position, comment: 'JellyBox');

  Future<void> clearBookmark(String streamId) => _api.deleteBookmark(streamId);

  /// Marks the episode played on the server, where other clients read it.
  Future<void> scrobble(String streamId) =>
      _api.scrobble(ids: [streamId], submission: true);

  /// Marks the episode back unplayed on the server. OpenSubsonic has no
  /// dedicated endpoint for this, but a reportPlayback stop at position 0
  /// is how the server derives the listen state, so it clears the flag.
  Future<void> markUnplayed(String streamId) => _api.reportPlayback(
    mediaId: streamId,
    mediaType: 'podcast',
    state: 'stopped',
    position: Duration.zero,
  );
}
