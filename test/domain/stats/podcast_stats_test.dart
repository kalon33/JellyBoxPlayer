import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/stats/listening_stats.dart';
import 'package:jplayer/src/domain/stats/podcast_stats.dart';

PodcastListen _listen(
  String episode,
  String channel,
  DateTime at,
  int minutes,
) => PodcastListen(
  episodeId: episode,
  channelId: channel,
  episodeTitle: 'Episode $episode',
  channelTitle: 'Show $channel',
  at: at.toUtc(),
  listened: Duration(minutes: minutes),
);

PodcastProgress _progress(
  String episode,
  String channel, {
  bool played = false,
  int position = 0,
  DateTime? at,
}) => PodcastProgress(
  episodeId: episode,
  channelId: channel,
  position: Duration(minutes: position),
  duration: const Duration(minutes: 40),
  played: played,
  updatedAt: (at ?? DateTime(2025, 6, 12)).toUtc(),
);

void main() {
  // Friday 2025-06-13, noon, local time.
  final now = DateTime(2025, 6, 13, 12);
  final listens = [
    _listen('e1', 'a', DateTime(2025, 6, 13, 8), 30),
    _listen('e1', 'a', DateTime(2025, 6, 13, 9), 10),
    _listen('e2', 'b', DateTime(2025, 6, 12, 22), 45),
    _listen('e3', 'a', DateTime(2025, 6, 11, 7), 20),
    _listen('e4', 'b', DateTime(2025, 5, 1, 7), 60),
    _listen('e5', 'c', DateTime(2024, 1, 10, 7), 25),
  ];
  final progress = {
    'e1': _progress('e1', 'a', played: true, at: DateTime(2025, 6, 13, 9, 50)),
    'e2': _progress('e2', 'b', position: 20),
    'e3': _progress('e3', 'a', played: true, at: DateTime(2025, 6, 11, 8)),
    'e4': _progress('e4', 'b', played: true, at: DateTime(2025, 5, 1, 8)),
  };

  PodcastStats compute(StatsPeriod period) => computePodcastStats(
    listens: listens,
    progress: progress,
    period: period,
    now: now,
  );

  test('sums listening time within the period', () {
    final month = compute(StatsPeriod.month);
    expect(month.listened, const Duration(minutes: 105));
    expect(month.episodesStarted, 3);
    expect(month.shows, 2);
    expect(month.activeDays, 3);
    expect(month.allTimeListened, const Duration(minutes: 190));

    final all = compute(StatsPeriod.all);
    expect(all.listened, const Duration(minutes: 190));
    expect(all.shows, 3);
  });

  test('counts finished and in-progress episodes', () {
    final month = compute(StatsPeriod.month);
    expect(month.episodesCompleted, 2, reason: 'e1 and e3; e4 is older');
    expect(month.episodesInProgress, 1, reason: 'e2 is at 20 of 40 minutes');
    expect(month.completionRate, closeTo(2 / 3, 1e-9));
    expect(compute(StatsPeriod.all).episodesCompleted, 3);
  });

  test('ranks shows and episodes by time', () {
    final month = compute(StatsPeriod.month);
    expect(month.topShows.map((e) => e.title), ['Show a', 'Show b']);
    expect(month.topShows.first.listened, const Duration(minutes: 60));
    expect(month.topShows.first.plays, 60, reason: 'plays holds minutes');
    expect(month.topShows.first.subtitle, '2 episodes');
    expect(month.topShows.last.subtitle, '1 episode');
    expect(month.topEpisodes.first.title, 'Episode e2');
    expect(month.topEpisodes.first.subtitle, 'Show b');
    expect(month.topEpisodes[1].title, 'Episode e1');
    expect(month.showShares.map((s) => s.minutes), [60, 45]);
  });

  test('buckets by day, hour and weekday', () {
    final month = compute(StatsPeriod.month);
    expect(month.dailyMinutes, hasLength(30));
    expect(month.dailyMinutes.last.count, 40);
    expect(month.dailyMinutes[28].count, 45, reason: 'Thursday 12 June');
    expect(month.dailyMinutes[27].count, 20, reason: 'Wednesday 11 June');
    expect(month.hourly[8], 30);
    expect(month.hourly[9], 10);
    expect(month.hourly[22], 45);
    expect(month.weekday[4], 40, reason: 'Friday');
    expect(month.peakWeekday, 3, reason: 'Thursday has 45 minutes');
    expect(month.peakHour, 22);
  });

  test('builds the 12-month series and the heatmap', () {
    final month = compute(StatsPeriod.week);
    expect(month.monthlyMinutes, hasLength(12));
    expect(month.monthlyMinutes.last.count, 105);
    expect(month.monthlyMinutes[10].count, 60, reason: 'May');
    expect(month.heatmap[DateTime(2025, 6, 13)], 40);
    expect(month.heatmap.containsKey(DateTime(2024, 1, 10)), isFalse);
  });

  test('streaks run over consecutive listening days', () {
    final month = compute(StatsPeriod.month);
    expect(month.currentStreak, 3);
    expect(month.longestStreak, 3);
  });

  test('recent listens come newest first', () {
    final recent = compute(StatsPeriod.all).recent;
    expect(recent.first.episodeTitle, 'Episode e1');
    expect(recent.first.listened, const Duration(minutes: 10));
    expect(recent.length, 6);
  });

  test('averages per active day', () {
    expect(
      compute(StatsPeriod.month).perActiveDay,
      const Duration(minutes: 35),
    );
  });

  test('empty history gives empty statistics', () {
    final stats = computePodcastStats(
      listens: const [],
      progress: const {},
      period: StatsPeriod.month,
      now: now,
    );
    expect(stats.isEmpty, isTrue);
    expect(stats.completionRate, isNull);
    expect(stats.perActiveDay, Duration.zero);
    expect(stats.topShows, isEmpty);
    expect(stats.currentStreak, 0);
  });
}
