import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/data/backend/subsonic/subsonic_client.dart';
import 'package:jplayer/src/data/podcasts/podcast_repository.dart';
import 'package:jplayer/src/data/providers/download_database_provider.dart';
import 'package:jplayer/src/data/providers/media_server_client_provider.dart';
import 'package:jplayer/src/data/providers/podcast_database_provider.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/core/enums/enums.dart';
import 'package:jplayer/src/domain/providers/app_settings_provider.dart';
import 'package:jplayer/src/domain/providers/downloads_revision_provider.dart';
import 'package:jplayer/src/domain/providers/playback_provider.dart';

/// The id a downloaded episode is kept under on this device; the same one
/// [PodcastEpisode.toLibraryItem] hands to the player, so offline playback
/// finds the file.
String podcastEpisodeDeviceId(PodcastEpisode episode) =>
    episode.origin == PodcastOrigin.local
    ? 'podcast-local:${episode.channelId}:${episode.id}'
    : (episode.streamId ?? episode.id);

/// Whether an episode can be saved on this device: it must have audio to
/// fetch, either an enclosure (local feeds) or a stream id (server).
bool podcastEpisodeDownloadable(PodcastEpisode episode) =>
    episode.origin == PodcastOrigin.local
    ? episode.audioUrl != null
    : episode.streamId != null;

/// Whether the episode's audio is saved on this device.
final podcastEpisodeDownloadedProvider = FutureProvider.autoDispose
    .family<bool, String>((ref, songId) async {
      ref.watch(downloadsRevisionProvider);
      return ref.watch(downloadDatabaseProvider).isSongDownloaded(songId);
    });

final podcastFeedFetcherProvider = Provider<PodcastFeedFetcher>(
  (ref) => PodcastFeedFetcher(),
);

final podcastRepositoryProvider = Provider<PodcastRepository>((ref) {
  final client = ref.watch(mediaServerClientProvider);
  return PodcastRepository(
    database: ref.watch(podcastDatabaseProvider),
    fetcher: ref.watch(podcastFeedFetcherProvider),
    server: client is SubsonicClient ? client.podcasts : null,
  );
});

/// True when the connected server manages podcasts itself.
final podcastServerSupportedProvider = FutureProvider<bool>(
  (ref) => ref.watch(podcastRepositoryProvider).serverSupported(),
);

/// Whether the Podcasts tab is shown: when the connected server implements
/// podcasts (a Subsonic server with a podcast provider), or when the user
/// forces it on to follow feeds kept on the device.
final podcastsAvailableProvider = Provider.autoDispose<bool>(
  (ref) =>
      ref.watch(settingProvider(AppSetting.forcePodcasts)) ||
      (ref.watch(podcastServerSupportedProvider).valueOrNull ?? false),
);

/// Whether the account may add, remove and refresh podcasts on the server.
final podcastCanManageProvider = FutureProvider.autoDispose<bool>(
  (ref) => ref.watch(podcastRepositoryProvider).canManageServer(),
);

final podcastSubscriptionsProvider =
    FutureProvider.autoDispose<List<PodcastChannel>>(
      (ref) => ref.watch(podcastRepositoryProvider).subscriptions(),
    );

final podcastNewestProvider = FutureProvider.autoDispose<List<PodcastEpisode>>(
  (ref) async {
    final episodes = await ref.watch(podcastRepositoryProvider).newest();
    await ref.read(podcastProgressProvider.notifier).syncServerState(episodes);
    return episodes;
  },
);

typedef PodcastKey = ({PodcastOrigin origin, String id});

/// A subscription with its episodes loaded.
final podcastChannelProvider = FutureProvider.autoDispose
    .family<PodcastChannel, PodcastKey>((ref, key) async {
      final subscriptions = await ref.watch(
        podcastSubscriptionsProvider.future,
      );
      final summary = subscriptions.firstWhere(
        (channel) => channel.origin == key.origin && channel.id == key.id,
      );
      final loaded = await ref
          .watch(podcastRepositoryProvider)
          .withEpisodes(summary);
      await ref
          .read(podcastProgressProvider.notifier)
          .syncServerState(loaded.episodes);
      return loaded;
    });

/// Saved listening positions by episode id.
class PodcastProgressNotifier
    extends StateNotifier<Map<String, PodcastProgress>> {
  PodcastProgressNotifier(this._repository) : super(const {}) {
    unawaited(reload());
  }

  final PodcastRepository _repository;

  Future<void> reload() async {
    try {
      final stored = await _repository.progress();
      if (mounted) state = stored;
    } on Object {
      // Progress is a convenience; the lists still work without it.
    }
  }

  Future<void> record(PodcastProgress progress) async {
    if (mounted) state = {...state, progress.episodeId: progress};
    await _repository.saveProgress(progress);
  }

  /// Imports the server-side listen state of episodes (Navidrome podcast
  /// extension): an episode the account finished on another device becomes
  /// played here too. Episodes without server state keep their local one.
  Future<void> syncServerState(Iterable<PodcastEpisode> episodes) async {
    for (final episode in episodes) {
      if (episode.origin != PodcastOrigin.server || !episode.played) continue;
      final local = state[episode.id];
      if (local == null || !local.played) {
        await record(
          PodcastProgress(
            episodeId: episode.id,
            channelId: episode.channelId,
            position: local?.position ?? (episode.position ?? Duration.zero),
            duration: local?.duration ?? episode.duration,
            played: true,
            updatedAt: DateTime.now(),
          ),
        );
      }
    }
  }

  Future<void> markPlayed(
    PodcastEpisode episode, {
    required bool played,
  }) async {
    final previous = state[episode.id];
    await record(
      PodcastProgress(
        episodeId: episode.id,
        channelId: episode.channelId,
        position: played ? previous?.position ?? Duration.zero : Duration.zero,
        duration: previous?.duration ?? episode.duration,
        played: played,
        updatedAt: DateTime.now(),
      ),
    );
    final streamId = episode.streamId;
    if (streamId != null) {
      if (played) {
        unawaited(_repository.clearServerBookmark(streamId));
        unawaited(_repository.markPlayedOnServer(episode));
      } else {
        unawaited(_repository.markUnplayedOnServer(episode));
      }
    }
  }
}

final podcastProgressProvider =
    StateNotifierProvider<
      PodcastProgressNotifier,
      Map<String, PodcastProgress>
    >((ref) => PodcastProgressNotifier(ref.watch(podcastRepositoryProvider)));

/// Where playback of [episode] should start: the newer of the position saved
/// on this device and the bookmark kept on the server.
Future<Duration> podcastResumePosition(
  PodcastRepository repository,
  PodcastEpisode episode,
  PodcastProgress? local,
) async {
  var position = local != null && local.resumable ? local.position : null;
  var updatedAt = local?.updatedAt;
  final streamId = episode.streamId;
  if (streamId != null && (local == null || !local.played)) {
    final remote = (await repository.serverBookmarks())[streamId];
    if (remote != null &&
        (updatedAt == null ||
            (remote.changed != null && remote.changed!.isAfter(updatedAt)))) {
      position = remote.position;
    }
  }
  return position ?? Duration.zero;
}

/// Bumped whenever listening time is written, so statistics refresh.
final podcastStatsRevisionProvider = StateProvider<int>((ref) => 0);

/// Plays podcast episodes through the regular player.
class PodcastPlayer {
  PodcastPlayer(this._ref);

  final Ref _ref;

  /// Starts [episode], resuming where the listener stopped.
  Future<void> play(PodcastEpisode episode, {PodcastChannel? channel}) async {
    final repository = _ref.read(podcastRepositoryProvider);
    final progress = _ref.read(podcastProgressProvider)[episode.id];
    final position = await podcastResumePosition(repository, episode, progress);
    final song = episode.toLibraryItem();
    final album = LibraryItem(
      id: 'podcast:${episode.channelId}',
      name: channel?.title ?? episode.channelTitle ?? 'Podcast',
      kind: ItemKind.album,
      albumName: channel?.title ?? episode.channelTitle,
      images: ImageRefs(primary: channel?.imageUrl?.toString()),
    );
    await _ref
        .read(playbackProvider.notifier)
        .play(
          song,
          [song],
          album,
          sourceId: album.id,
          initialPosition: position > Duration.zero ? position : null,
          resuming: position > Duration.zero,
        );
  }
}

final podcastPlayerProvider = Provider<PodcastPlayer>(PodcastPlayer.new);

/// Persists the position of the episode being played. Read once at startup.
class PodcastProgressRecorder {
  PodcastProgressRecorder({
    required Future<void> Function(PodcastProgress progress) save,
    required Future<void> Function(String streamId, Duration position)
    saveBookmark,
    required Future<void> Function(String streamId) clearBookmark,
    Future<void> Function(PodcastListen listen)? listened,
    DateTime Function()? now,
  }) : _save = save,
       _listened = listened,
       _saveBookmark = saveBookmark,
       _clearBookmark = clearBookmark,
       _now = now ?? DateTime.now;

  static const _localInterval = Duration(seconds: 10);
  static const _serverInterval = Duration(seconds: 30);

  final Future<void> Function(PodcastProgress progress) _save;
  final Future<void> Function(String streamId, Duration position) _saveBookmark;
  final Future<void> Function(String streamId) _clearBookmark;
  final Future<void> Function(PodcastListen listen)? _listened;
  final DateTime Function() _now;

  /// Listening time not yet written, and where the last tick was.
  static const _listenFlush = Duration(seconds: 15);
  static const _maxTick = Duration(seconds: 3);
  Duration _pendingListen = Duration.zero;
  Duration? _tickPosition;
  DateTime? _pendingSince;

  String? _episodeKey;
  LibraryItem? _song;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  Duration _lastSaved = Duration.zero;
  Duration _lastServerSave = Duration.zero;
  PlaybackStatus _status = PlaybackStatus.stopped;
  bool _finishedRecorded = false;

  void onState(PlaybackState? previous, PlaybackState next) {
    final index = next.currentMediaIndex;
    final song = index == null ? null : next.songs.elementAtOrNull(index);
    final key = song != null && song.isPodcastEpisode ? song.id : null;

    if (_episodeKey != null && _episodeKey != key) {
      _flushListen();
      _tickPosition = null;
      _flush(finished: false);
      _episodeKey = null;
    }
    if (key == null || song == null) return;

    if (_episodeKey != key) {
      _episodeKey = key;
      _lastSaved = next.position;
      _lastServerSave = next.position;
      _finishedRecorded = false;
      _position = Duration.zero;
      _duration = Duration.zero;
    }
    _song = song;
    _trackListening(next);
    final reported = next.totalDuration ?? song.duration;
    if (reported > Duration.zero) _duration = reported;

    final becameIdle =
        _status.isPlaying && (next.status.isPaused || next.status.isStopped);
    _status = next.status;
    if (next.status == PlaybackStatus.buffering ||
        next.status == PlaybackStatus.error) {
      return;
    }
    // A fresh start reports 0:00 for a moment before seeking to the resume
    // point; that must not overwrite the saved position.
    if (next.position > const Duration(seconds: 1)) _position = next.position;

    final finished =
        _duration > Duration.zero &&
        _position > Duration.zero &&
        _duration - _position <= podcastFinishedRemaining;
    final due = (_position - _lastSaved).abs() >= _localInterval;
    if (finished && _finishedRecorded) return;
    if (becameIdle || due || finished) {
      _finishedRecorded = finished;
      _flush(finished: finished);
    }
  }

  /// Adds up the time actually played: position steps of a few seconds while
  /// playing. Seeks (big jumps) and pauses do not count.
  void _trackListening(PlaybackState next) {
    if (_listened == null) return;
    if (!next.status.isPlaying) {
      _tickPosition = next.position;
      _flushListen();
      return;
    }
    final previous = _tickPosition;
    _tickPosition = next.position;
    if (previous == null) return;
    final step = next.position - previous;
    if (step <= Duration.zero || step > _maxTick) return;
    _pendingSince ??= _now();
    _pendingListen += step;
    if (_pendingListen >= _listenFlush) _flushListen();
  }

  void _flushListen() {
    final song = _song;
    final episodeId = song?.podcastEpisodeId;
    final channelId = song?.podcastChannelId;
    final since = _pendingSince;
    final listened = _pendingListen;
    _pendingListen = Duration.zero;
    _pendingSince = null;
    final callback = _listened;
    if (callback == null ||
        song == null ||
        episodeId == null ||
        channelId == null ||
        since == null ||
        listened <= Duration.zero) {
      return;
    }
    unawaited(
      callback(
        PodcastListen(
          episodeId: episodeId,
          channelId: channelId,
          episodeTitle: song.name,
          channelTitle: song.albumName ?? '',
          at: since,
          listened: listened,
        ),
      ),
    );
  }

  void _flush({required bool finished}) {
    final song = _song;
    final episodeId = song?.podcastEpisodeId;
    final channelId = song?.podcastChannelId;
    if (song == null || episodeId == null || channelId == null) return;
    if (_position <= Duration.zero && !finished) return;
    _lastSaved = _position;
    unawaited(
      _save(
        PodcastProgress(
          episodeId: episodeId,
          channelId: channelId,
          position: finished ? Duration.zero : _position,
          duration: _duration,
          played: finished,
          updatedAt: _now(),
        ),
      ),
    );
    // `ep-` ids are not library media files: the server cannot bookmark them,
    // so their position lives on the device only.
    final isServerEpisode =
        !song.id.startsWith('podcast-local:') && !song.id.startsWith('ep-');
    if (!isServerEpisode) return;
    if (finished) {
      unawaited(_clearBookmark(song.id));
    } else if ((_position - _lastServerSave).abs() >= _serverInterval ||
        !_status.isPlaying) {
      _lastServerSave = _position;
      unawaited(_saveBookmark(song.id, _position));
    }
  }
}

final podcastProgressRecorderProvider = Provider<PodcastProgressRecorder>((
  ref,
) {
  final recorder = PodcastProgressRecorder(
    save: (progress) =>
        ref.read(podcastProgressProvider.notifier).record(progress),
    saveBookmark: (id, position) =>
        ref.read(podcastRepositoryProvider).saveServerBookmark(id, position),
    clearBookmark: (id) =>
        ref.read(podcastRepositoryProvider).clearServerBookmark(id),
    listened: (listen) async {
      await ref.read(podcastRepositoryProvider).addListen(listen);
      ref.read(podcastStatsRevisionProvider.notifier).state++;
    },
  );
  ref.listen(playbackProvider, recorder.onState);
  return recorder;
});
