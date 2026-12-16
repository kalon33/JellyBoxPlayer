import 'package:jplayer/src/l10n/app_language.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/stats/listening_stats.dart';

/// One episode heard recently, for the "Recently listened" list.
class RecentListen {
  const RecentListen({
    required this.episodeTitle,
    required this.channelTitle,
    required this.at,
    required this.listened,
  });

  final String episodeTitle;
  final String channelTitle;
  final DateTime at;
  final Duration listened;
}

/// A show's share of the listening time, in minutes.
class ShowShare {
  const ShowShare(this.name, this.minutes);

  final String name;
  final int minutes;
}

class PodcastStats {
  const PodcastStats({
    required this.period,
    required this.listened,
    required this.episodesStarted,
    required this.episodesCompleted,
    required this.episodesInProgress,
    required this.shows,
    required this.activeDays,
    required this.currentStreak,
    required this.longestStreak,
    required this.dailyMinutes,
    required this.monthlyMinutes,
    required this.hourly,
    required this.weekday,
    required this.heatmap,
    required this.topShows,
    required this.topEpisodes,
    required this.showShares,
    required this.recent,
    required this.allTimeListened,
  });

  final StatsPeriod period;
  final Duration listened;

  /// Distinct episodes with listening time in the period.
  final int episodesStarted;

  /// Episodes finished during the period.
  final int episodesCompleted;

  /// Episodes begun and not finished, whatever the period.
  final int episodesInProgress;
  final int shows;
  final int activeDays;
  final int currentStreak;
  final int longestStreak;

  /// Minutes per day (the last 90 days at most), oldest first.
  final List<DayCount> dailyMinutes;

  /// Minutes per month over the last 12 months, oldest first.
  final List<DayCount> monthlyMinutes;

  /// 24 buckets of minutes, hour of day.
  final List<int> hourly;

  /// 7 buckets of minutes, Monday first.
  final List<int> weekday;

  /// Minutes per local day over the last 26 weeks, whatever the period.
  final Map<DateTime, int> heatmap;

  /// Ranked by listening time; [RankedEntry.plays] holds the minutes.
  final List<RankedEntry> topShows;
  final List<RankedEntry> topEpisodes;
  final List<ShowShare> showShares;
  final List<RecentListen> recent;
  final Duration allTimeListened;

  bool get isEmpty => listened == Duration.zero;

  /// Share of the episodes started in the period that were finished, 0..1.
  double? get completionRate => episodesStarted == 0
      ? null
      : (episodesCompleted / episodesStarted).clamp(0.0, 1.0);

  Duration get perActiveDay =>
      activeDays == 0 ? Duration.zero : listened ~/ activeDays;

  int get peakHour => _argMax(hourly);

  int get peakWeekday => _argMax(weekday);
}

int _argMax(List<int> values) {
  var best = 0;
  for (var i = 1; i < values.length; i++) {
    if (values[i] > values[best]) best = i;
  }
  return best;
}

DateTime _day(DateTime moment) {
  final local = moment.toLocal();
  return DateTime(local.year, local.month, local.day);
}

class _Tally {
  _Tally(this.title, [this.subtitle]);

  String title;
  String? subtitle;
  Duration listened = Duration.zero;
  final episodes = <String>{};
}

List<RankedEntry> _ranked(
  Map<String, _Tally> tallies, {
  required String Function(_Tally tally) subtitle,
  int limit = 10,
}) {
  final entries = tallies.entries.toList()
    ..sort((a, b) {
      final byTime = b.value.listened.compareTo(a.value.listened);
      return byTime != 0 ? byTime : a.value.title.compareTo(b.value.title);
    });
  return [
    for (final entry in entries.take(limit))
      RankedEntry(
        key: entry.key,
        title: entry.value.title,
        subtitle: subtitle(entry.value),
        plays: entry.value.listened.inMinutes,
        listened: entry.value.listened,
      ),
  ];
}

/// Podcast statistics from the listening time recorded on this device and the
/// saved positions (which say what was finished). Pure: [now] is injected.
PodcastStats computePodcastStats({
  required List<PodcastListen> listens,
  required Map<String, PodcastProgress> progress,
  required StatsPeriod period,
  required DateTime now,
  String Function(int episodes)? episodesLabel,
  int topCount = 10,
}) {
  final label =
      episodesLabel ?? (n) => trn(n, '{count} episode', '{count} episodes');
  final today = _day(now);
  final days = period.days;
  final start = days == null
      ? null
      : DateTime(today.year, today.month, today.day - (days - 1));
  bool inPeriod(DateTime moment) =>
      start == null || !_day(moment).isBefore(start);

  final allDays = <DateTime>{};
  final heatmapStart = DateTime(today.year, today.month, today.day - 26 * 7);
  final heatmap = <DateTime, int>{};
  final perDay = <DateTime, Duration>{};
  final perMonth = <DateTime, Duration>{};
  final hourly = List<Duration>.filled(24, Duration.zero);
  final weekday = List<Duration>.filled(7, Duration.zero);
  final shows = <String, _Tally>{};
  final episodes = <String, _Tally>{};
  final activeInPeriod = <DateTime>{};
  final startedEpisodes = <String>{};
  var listened = Duration.zero;
  var allTime = Duration.zero;

  final ordered = [...listens]..sort((a, b) => a.at.compareTo(b.at));
  for (final listen in ordered) {
    allTime += listen.listened;
    final local = listen.at.toLocal();
    final day = DateTime(local.year, local.month, local.day);
    allDays.add(day);
    final month = DateTime(local.year, local.month);
    perMonth[month] = (perMonth[month] ?? Duration.zero) + listen.listened;
    if (!day.isBefore(heatmapStart)) {
      heatmap[day] = (heatmap[day] ?? 0) + listen.listened.inSeconds;
    }
    if (!inPeriod(listen.at)) continue;

    listened += listen.listened;
    activeInPeriod.add(day);
    startedEpisodes.add(listen.episodeId);
    perDay[day] = (perDay[day] ?? Duration.zero) + listen.listened;
    hourly[local.hour] += listen.listened;
    weekday[local.weekday - 1] += listen.listened;

    final show = shows.putIfAbsent(
      listen.channelId,
      () => _Tally(
        listen.channelTitle.isEmpty ? listen.channelId : listen.channelTitle,
      ),
    );
    show.listened += listen.listened;
    show.episodes.add(listen.episodeId);
    final episode = episodes.putIfAbsent(
      listen.episodeId,
      () => _Tally(
        listen.episodeTitle.isEmpty ? listen.episodeId : listen.episodeTitle,
        listen.channelTitle,
      ),
    );
    episode.listened += listen.listened;
  }
  // Heatmap values are minutes, rounded up so a short listen still shows.
  for (final day in heatmap.keys.toList()) {
    heatmap[day] = (heatmap[day]! / 60).ceil();
  }
  final streaks = computeStreaks(allDays, now);

  final completed = progress.values
      .where((p) => p.played && inPeriod(p.updatedAt))
      .length;
  final inProgress = progress.values.where((p) => p.resumable).length;

  final dailySpan = days == null ? 90 : (days > 90 ? 90 : days);
  final daily = [
    for (var i = dailySpan - 1; i >= 0; i--)
      () {
        final day = DateTime(today.year, today.month, today.day - i);
        return DayCount(day, (perDay[day] ?? Duration.zero).inMinutes);
      }(),
  ];
  final monthly = [
    for (var i = 11; i >= 0; i--)
      () {
        final month = DateTime(today.year, today.month - i);
        return DayCount(month, (perMonth[month] ?? Duration.zero).inMinutes);
      }(),
  ];

  final shares = shows.values.toList()
    ..sort((a, b) => b.listened.compareTo(a.listened));

  final recent = <RecentListen>[];
  for (final listen in ordered.reversed) {
    recent.add(
      RecentListen(
        episodeTitle: listen.episodeTitle.isEmpty
            ? listen.episodeId
            : listen.episodeTitle,
        channelTitle: listen.channelTitle,
        at: listen.at,
        listened: listen.listened,
      ),
    );
    if (recent.length == 20) break;
  }

  return PodcastStats(
    period: period,
    listened: listened,
    episodesStarted: startedEpisodes.length,
    episodesCompleted: completed,
    episodesInProgress: inProgress,
    shows: shows.length,
    activeDays: activeInPeriod.length,
    currentStreak: streaks.current,
    longestStreak: streaks.longest,
    dailyMinutes: daily,
    monthlyMinutes: monthly,
    hourly: [for (final d in hourly) d.inMinutes],
    weekday: [for (final d in weekday) d.inMinutes],
    heatmap: heatmap,
    topShows: _ranked(
      shows,
      subtitle: (t) => label(t.episodes.length),
      limit: topCount,
    ),
    topEpisodes: _ranked(
      episodes,
      subtitle: (t) => t.subtitle ?? '',
      limit: topCount,
    ),
    showShares: [
      for (final show in shares.take(8))
        ShowShare(show.title, show.listened.inMinutes),
    ],
    recent: recent,
    allTimeListened: allTime,
  );
}
