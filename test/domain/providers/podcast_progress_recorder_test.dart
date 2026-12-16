import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';

PlaybackState _state(
  LibraryItem? song,
  Duration position,
  PlaybackStatus status, {
  Duration? total,
}) => PlaybackState(
  album: null,
  songs: [?song],
  status: status,
  position: position,
  cacheProgress: Duration.zero,
  totalDuration: total,
  currentMediaIndex: song == null ? null : 0,
);

void main() {
  final episode = PodcastEpisode(
    id: 'ep1',
    channelId: 'ch1',
    title: 'Episode',
    origin: PodcastOrigin.server,
    streamId: 'media-1',
    duration: const Duration(minutes: 40),
  ).toLibraryItem();
  final localEpisode = PodcastEpisode(
    id: 'g',
    channelId: 'https://feed',
    title: 'Local',
    origin: PodcastOrigin.local,
    audioUrl: 'https://cdn/a.mp3',
    duration: const Duration(minutes: 40),
  ).toLibraryItem();
  final plainSong = const LibraryItem(
    id: 's',
    name: 'Song',
    kind: ItemKind.song,
  );

  late List<PodcastProgress> saved;
  late List<(String, Duration)> bookmarks;
  late List<String> cleared;
  late List<PodcastListen> listens;
  late PodcastProgressRecorder recorder;

  setUp(() {
    saved = [];
    bookmarks = [];
    cleared = [];
    listens = [];
    recorder = PodcastProgressRecorder(
      save: (p) async => saved.add(p),
      saveBookmark: (id, position) async => bookmarks.add((id, position)),
      clearBookmark: (id) async => cleared.add(id),
      listened: (listen) async => listens.add(listen),
      now: () => DateTime.utc(2025),
    );
  });

  void feed(Duration position, PlaybackStatus status, {LibraryItem? song}) =>
      recorder.onState(null, _state(song ?? episode, position, status));

  test('ignores ordinary songs', () {
    recorder.onState(
      null,
      _state(plainSong, const Duration(minutes: 5), PlaybackStatus.playing),
    );
    expect(saved, isEmpty);
  });

  test('saves every ten seconds of playback, not on every tick', () {
    feed(const Duration(seconds: 2), PlaybackStatus.playing);
    feed(const Duration(seconds: 6), PlaybackStatus.playing);
    expect(saved, isEmpty);
    feed(const Duration(seconds: 13), PlaybackStatus.playing);
    expect(saved, hasLength(1));
    expect(saved.single.position, const Duration(seconds: 13));
    expect(saved.single.episodeId, 'ep1');
    expect(saved.single.channelId, 'ch1');
  });

  test('saves on pause and mirrors it to a server bookmark', () {
    feed(const Duration(seconds: 3), PlaybackStatus.playing);
    feed(const Duration(seconds: 4), PlaybackStatus.paused);
    expect(saved.single.position, const Duration(seconds: 4));
    expect(bookmarks.single, ('media-1', const Duration(seconds: 4)));
  });

  test('local episodes never touch server bookmarks', () {
    feed(
      const Duration(seconds: 3),
      PlaybackStatus.playing,
      song: localEpisode,
    );
    feed(const Duration(seconds: 4), PlaybackStatus.paused, song: localEpisode);
    expect(saved, hasLength(1));
    expect(bookmarks, isEmpty);
    expect(cleared, isEmpty);
  });

  test('the 0:00 reported before the resume seek does not erase progress', () {
    feed(Duration.zero, PlaybackStatus.buffering);
    feed(Duration.zero, PlaybackStatus.playing);
    feed(Duration.zero, PlaybackStatus.paused);
    expect(saved, isEmpty);
  });

  test('marks the episode played near the end, once', () {
    recorder
      ..onState(
        null,
        _state(
          episode,
          const Duration(minutes: 39, seconds: 45),
          PlaybackStatus.playing,
          total: const Duration(minutes: 40),
        ),
      )
      ..onState(
        null,
        _state(
          episode,
          const Duration(minutes: 39, seconds: 50),
          PlaybackStatus.playing,
          total: const Duration(minutes: 40),
        ),
      );
    expect(saved, hasLength(1));
    expect(saved.single.played, isTrue);
    expect(saved.single.position, Duration.zero);
    expect(cleared, ['media-1']);
  });

  test('switching episode flushes the previous one', () {
    feed(const Duration(seconds: 30), PlaybackStatus.playing);
    recorder.onState(
      null,
      _state(plainSong, Duration.zero, PlaybackStatus.playing),
    );
    expect(saved.last.position, const Duration(seconds: 30));
  });

  test('PodcastProgress.resumable ignores the first seconds and played', () {
    PodcastProgress p(int s, {bool played = false}) => PodcastProgress(
      episodeId: 'e',
      channelId: 'c',
      position: Duration(seconds: s),
      duration: const Duration(minutes: 1),
      played: played,
      updatedAt: DateTime.utc(2025),
    );
    expect(p(2).resumable, isFalse);
    expect(p(30).resumable, isTrue);
    expect(p(30).fraction, 0.5);
    expect(p(30, played: true).resumable, isFalse);
  });

  test('Navidrome episodes (ep- ids) are kept on the device only', () {
    final navidrome = PodcastEpisode(
      id: 'ep-9',
      channelId: 'pc-1',
      title: 'Streamed',
      origin: PodcastOrigin.server,
      duration: const Duration(minutes: 40),
    ).toLibraryItem();
    expect(navidrome.id, 'ep-9');
    feed(const Duration(seconds: 3), PlaybackStatus.playing, song: navidrome);
    feed(const Duration(seconds: 4), PlaybackStatus.paused, song: navidrome);
    expect(saved.single.episodeId, 'ep-9');
    expect(bookmarks, isEmpty);
  });

  group('listening time', () {
    test('adds up the seconds actually played and writes them in batches', () {
      for (var second = 0; second <= 20; second++) {
        feed(Duration(seconds: second), PlaybackStatus.playing);
      }
      // 15 s reached the flush threshold; the rest is still pending.
      expect(listens, hasLength(1));
      expect(listens.single.listened, const Duration(seconds: 15));
      expect(listens.single.episodeId, 'ep1');
      expect(listens.single.channelId, 'ch1');
      expect(listens.single.episodeTitle, 'Episode');
      feed(const Duration(seconds: 21), PlaybackStatus.paused);
      expect(listens, hasLength(2));
      expect(listens.last.listened, const Duration(seconds: 5));
    });

    test('a seek is not listening time', () {
      feed(const Duration(seconds: 1), PlaybackStatus.playing);
      feed(const Duration(seconds: 2), PlaybackStatus.playing);
      feed(const Duration(minutes: 20), PlaybackStatus.playing);
      feed(const Duration(minutes: 20, seconds: 1), PlaybackStatus.playing);
      feed(const Duration(minutes: 20, seconds: 1), PlaybackStatus.paused);
      expect(
        listens.fold(Duration.zero, (sum, l) => sum + l.listened),
        const Duration(seconds: 2),
      );
    });

    test('pausing does not accumulate, resuming carries on', () {
      feed(const Duration(seconds: 1), PlaybackStatus.playing);
      feed(const Duration(seconds: 3), PlaybackStatus.playing);
      feed(const Duration(seconds: 3), PlaybackStatus.paused);
      feed(const Duration(seconds: 3), PlaybackStatus.paused);
      feed(const Duration(seconds: 3), PlaybackStatus.playing);
      feed(const Duration(seconds: 5), PlaybackStatus.playing);
      feed(const Duration(seconds: 5), PlaybackStatus.paused);
      expect(
        listens.fold(Duration.zero, (sum, l) => sum + l.listened),
        const Duration(seconds: 4),
      );
    });

    test('ordinary songs add nothing', () {
      feed(const Duration(seconds: 1), PlaybackStatus.playing, song: plainSong);
      feed(const Duration(seconds: 3), PlaybackStatus.playing, song: plainSong);
      feed(const Duration(seconds: 3), PlaybackStatus.paused, song: plainSong);
      expect(listens, isEmpty);
    });
  });
}
