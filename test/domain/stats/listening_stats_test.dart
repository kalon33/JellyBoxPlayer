import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/stats/listening_stats.dart';

LibraryItem _song(
  String id, {
  required String artist,
  String album = 'Album',
  List<String> genres = const [],
  int seconds = 200,
}) => LibraryItem(
  id: id,
  name: 'Song $id',
  kind: ItemKind.song,
  duration: Duration(seconds: seconds),
  albumId: 'al-$album',
  albumName: album,
  artists: [ArtistRef(id: 'ar-$artist', name: artist)],
  genres: genres,
);

void main() {
  // Friday 2025-06-13, noon, local time.
  final now = DateTime(2025, 6, 13, 12);
  final songs = {
    'a': _song('a', artist: 'Alpha', genres: ['Rock']),
    'b': _song('b', artist: 'Beta', album: 'Other', genres: ['Rock', 'Pop']),
    'c': _song('c', artist: 'Alpha', genres: ['Jazz']),
  };
  PlayRecord at(String id, DateTime when) =>
      (songId: id, playedAt: when.toUtc());

  final plays = [
    at('a', DateTime(2025, 6, 13, 9)),
    at('a', DateTime(2025, 6, 13, 21)),
    at('b', DateTime(2025, 6, 12, 21, 30)),
    at('c', DateTime(2025, 6, 11, 21, 45)),
    at('a', DateTime(2025, 5, 1, 8)),
    at('b', DateTime(2024, 1, 10, 8)),
  ];

  ListeningStats run(StatsPeriod period) => computeListeningStats(
    plays: plays,
    songs: songs,
    period: period,
    now: now,
  );

  test('counts only the selected period', () {
    expect(run(StatsPeriod.week).totalPlays, 4);
    expect(
      run(StatsPeriod.month).totalPlays,
      4,
      reason: '1 May is 43 days ago',
    );
    expect(run(StatsPeriod.quarter).totalPlays, 5);
    expect(run(StatsPeriod.year).totalPlays, 5);
    expect(run(StatsPeriod.all).totalPlays, 6);
    expect(run(StatsPeriod.week).allTimePlays, 6);
  });

  test('ranks songs, artists and albums', () {
    final stats = run(StatsPeriod.week);
    expect(stats.topSongs.first.key, 'a');
    expect(stats.topSongs.first.plays, 2);
    expect(stats.topArtists.map((e) => '${e.title}:${e.plays}'), [
      'Alpha:3',
      'Beta:1',
    ]);
    expect(stats.topAlbums.first.title, 'Album');
    expect(stats.uniqueSongs, 3);
    expect(stats.uniqueArtists, 2);
  });

  test('sums listening time from song durations', () {
    expect(run(StatsPeriod.week).listeningTime, const Duration(seconds: 800));
  });

  test('buckets by hour and weekday (Monday first)', () {
    final stats = run(StatsPeriod.week);
    expect(stats.hourly[21], 3);
    expect(stats.hourly[9], 1);
    expect(stats.peakHour, 21);
    // 2025-06-13 is a Friday.
    expect(stats.weekday[4], 2);
    expect(stats.peakWeekday, 4);
  });

  test('genre shares are ordered by plays', () {
    final stats = run(StatsPeriod.week);
    expect(stats.genres.first.name, 'Rock');
    expect(stats.genres.first.plays, 3);
  });

  test('streaks: three consecutive days up to today', () {
    final stats = run(StatsPeriod.all);
    expect(stats.currentStreak, 3);
    expect(stats.longestStreak, 3);
    expect(stats.activeDays, 5);
  });

  test('a streak survives until the day is over', () {
    final days = {DateTime(2025, 6, 11), DateTime(2025, 6, 12)};
    expect(computeStreaks(days, now).current, 2);
    expect(
      computeStreaks({DateTime(2025, 6, 9)}, now).current,
      0,
      reason: 'two idle days break it',
    );
  });

  test('daily series is zero-filled and ends today', () {
    final stats = run(StatsPeriod.week);
    expect(stats.dailyActivity, hasLength(7));
    expect(stats.dailyActivity.last.day, DateTime(2025, 6, 13));
    expect(stats.dailyActivity.last.count, 2);
    expect(stats.dailyActivity.first.count, 0);
  });

  test('monthly chart covers 12 months of the whole history', () {
    final stats = run(StatsPeriod.week);
    expect(stats.monthlyActivity, hasLength(12));
    expect(stats.monthlyActivity.last.count, 4);
    expect(stats.monthlyActivity[stats.monthlyActivity.length - 2].count, 1);
  });

  test('new artists are those first heard inside the period', () {
    // Beta was first heard in January 2024, Alpha on 2025-05-01.
    expect(run(StatsPeriod.week).newArtists, 0);
    expect(run(StatsPeriod.month).newArtists, 0);
    expect(run(StatsPeriod.quarter).newArtists, 1);
  });

  test('plays of unknown songs still count', () {
    final stats = computeListeningStats(
      plays: [at('zzz', DateTime(2025, 6, 13, 10))],
      songs: const {},
      period: StatsPeriod.week,
      now: now,
    );
    expect(stats.totalPlays, 1);
    expect(stats.topSongs, isEmpty);
    expect(stats.hourly[10], 1);
  });

  test('empty history', () {
    final stats = computeListeningStats(
      plays: const [],
      songs: const {},
      period: StatsPeriod.all,
      now: now,
    );
    expect(stats.isEmpty, isTrue);
    expect(stats.currentStreak, 0);
    expect(stats.playsPerActiveDay, 0);
  });
}
