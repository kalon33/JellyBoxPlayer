import 'package:jplayer/src/domain/models/library_item/audio_source_info.dart';
import 'package:jplayer/src/domain/models/library_item/image_refs.dart';
import 'package:jplayer/src/domain/models/library_item/item_kind.dart';
import 'package:jplayer/src/domain/models/library_item/library_item.dart';

/// Where a podcast subscription lives.
enum PodcastOrigin {
  /// Managed by the media server (OpenSubsonic `getPodcasts` family).
  server,

  /// RSS feed subscribed on this device only.
  local,
}

/// Download state of a server-side episode (OpenSubsonic `PodcastEpisode`).
enum PodcastEpisodeStatus {
  newEpisode,
  downloading,
  completed,
  error,
  deleted,
  skipped;

  static PodcastEpisodeStatus parse(String? value) => switch (value) {
    'new' => newEpisode,
    'downloading' => downloading,
    'completed' => completed,
    'error' => error,
    'deleted' => deleted,
    'skipped' => skipped,
    _ => newEpisode,
  };
}

/// Key under which podcast episodes carry their identity in
/// [LibraryItem.externalIds]. Episodes are otherwise ordinary songs, so this
/// is what lets the player skip scrobbling and record resume positions.
const podcastEpisodeKey = 'podcastEpisode';
const podcastChannelKey = 'podcastChannel';

extension PodcastLibraryItem on LibraryItem {
  bool get isPodcastEpisode => externalIds.containsKey(podcastEpisodeKey);

  String? get podcastEpisodeId => externalIds[podcastEpisodeKey];

  String? get podcastChannelId => externalIds[podcastChannelKey];
}

class PodcastEpisode {
  const PodcastEpisode({
    required this.id,
    required this.channelId,
    required this.title,
    required this.origin,
    this.streamId,
    this.audioUrl,
    this.description,
    this.publishedAt,
    this.duration = Duration.zero,
    this.status = PodcastEpisodeStatus.completed,
    this.position,
    this.played = false,
    this.imageUrl,
    this.channelTitle,
    this.container,
    this.codec,
    this.errorMessage,
  });

  /// Stable key: the server episode id, or the RSS `guid` for local ones.
  final String id;
  final String channelId;
  final String title;
  final PodcastOrigin origin;

  /// Server episodes: the media id to hand to `stream`. Absent until the
  /// server has downloaded the episode.
  final String? streamId;

  /// Local episodes: the enclosure URL.
  final String? audioUrl;
  final String? description;
  final DateTime? publishedAt;
  final Duration duration;
  final PodcastEpisodeStatus status;

  /// Server-side listen state (Navidrome podcast extension): where the
  /// account last stopped, and whether the episode was finished.
  final Duration? position;
  final bool played;
  final Uri? imageUrl;
  final String? channelTitle;
  final String? container;
  final String? codec;
  final String? errorMessage;

  bool get isPlayable => origin == PodcastOrigin.local
      ? audioUrl != null
      // Navidrome proxies the publisher's enclosure for `ep-` ids, so a server
      // episode streams without being downloaded first.
      : status != PodcastEpisodeStatus.error &&
            status != PodcastEpisodeStatus.deleted &&
            status != PodcastEpisodeStatus.skipped;

  PodcastEpisode copyWith({
    PodcastEpisodeStatus? status,
    String? streamId,
    Duration? position,
    bool? played,
  }) => PodcastEpisode(
    id: id,
    channelId: channelId,
    title: title,
    origin: origin,
    streamId: streamId ?? this.streamId,
    audioUrl: audioUrl,
    description: description,
    publishedAt: publishedAt,
    duration: duration,
    status: status ?? this.status,
    position: position ?? this.position,
    played: played ?? this.played,
    imageUrl: imageUrl,
    channelTitle: channelTitle,
    container: container,
    codec: codec,
    errorMessage: errorMessage,
  );

  /// The playable form handed to the player.
  LibraryItem toLibraryItem() {
    final isLocal = origin == PodcastOrigin.local;
    final url = audioUrl;
    return LibraryItem(
      id: isLocal ? 'podcast-local:$channelId:$id' : (streamId ?? id),
      name: title,
      kind: ItemKind.song,
      duration: duration,
      path: isLocal ? url : null,
      overview: description,
      albumName: channelTitle,
      albumArtist: channelTitle,
      dateAdded: publishedAt,
      images: ImageRefs(primary: imageUrl?.toString()),
      audioSources: [AudioSourceInfo(container: container, codec: codec)],
      externalIds: {podcastEpisodeKey: id, podcastChannelKey: channelId},
    );
  }
}

class PodcastChannel {
  const PodcastChannel({
    required this.id,
    required this.title,
    required this.origin,
    this.url,
    this.description,
    this.imageUrl,
    this.episodes = const [],
    this.status = PodcastEpisodeStatus.completed,
    this.errorMessage,
  });

  /// Server channel id, or the feed URL for local subscriptions.
  final String id;
  final String title;
  final PodcastOrigin origin;
  final String? url;
  final String? description;
  final Uri? imageUrl;
  final List<PodcastEpisode> episodes;
  final PodcastEpisodeStatus status;
  final String? errorMessage;

  PodcastChannel withEpisodes(List<PodcastEpisode> episodes) => PodcastChannel(
    id: id,
    title: title,
    origin: origin,
    url: url,
    description: description,
    imageUrl: imageUrl,
    episodes: episodes,
    status: status,
    errorMessage: errorMessage,
  );
}

/// Where the listener stopped in an episode.
class PodcastProgress {
  const PodcastProgress({
    required this.episodeId,
    required this.channelId,
    required this.position,
    required this.updatedAt,
    this.duration = Duration.zero,
    this.played = false,
  });

  final String episodeId;
  final String channelId;
  final Duration position;
  final Duration duration;
  final bool played;
  final DateTime updatedAt;

  /// 0..1, or null when the duration is not known yet.
  double? get fraction => duration <= Duration.zero
      ? null
      : (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0);

  /// Worth offering "continue from here".
  bool get resumable => !played && position >= const Duration(seconds: 5);
}

/// Time spent on one episode during one clock hour (UTC); the unit podcast
/// statistics are built from.
class PodcastListen {
  const PodcastListen({
    required this.episodeId,
    required this.channelId,
    required this.at,
    required this.listened,
    this.episodeTitle = '',
    this.channelTitle = '',
  });

  final String episodeId;
  final String channelId;
  final String episodeTitle;
  final String channelTitle;
  final DateTime at;
  final Duration listened;
}

/// An episode is counted as finished when this little is left.
const podcastFinishedRemaining = Duration(seconds: 30);
