import 'package:jplayer/src/domain/models/models.dart';

/// One entry of the play history: a song and when it was heard.
typedef PlayRecord = ({String songId, DateTime playedAt});

enum StatsPeriod {
  week('7 days', 7),
  month('30 days', 30),
  quarter('90 days', 90),
  year('1 year', 365),
  all('All time', null);

  const StatsPeriod(this.label, this.days);

  final String label;
  final int? days;
}

class DayCount {
  const DayCount(this.day, this.count);

  final DateTime day;
  final int count;
}

class RankedEntry {
  const RankedEntry({
    required this.key,
    required this.title,
    required this.plays,
    this.subtitle,
    this.cover,
    this.artistId,
    this.listened = Duration.zero,
  });

  final String key;
  final String title;
  final String? subtitle;
  final int plays;
  final Duration listened;

  /// A song whose artwork stands for the entry.
  final LibraryItem? cover;
  final String? artistId;
}

class GenreShare {
  const GenreShare(this.name, this.plays);

  final String name;
  final int plays;
}

class RecentPlay {
  const RecentPlay(this.song, this.playedAt);

  final LibraryItem song;
  final DateTime playedAt;
}

class ListeningStats {
  const ListeningStats({
    required this.period,
    required this.totalPlays,
    required this.listeningTime,
    required this.uniqueSongs,
    required this.uniqueArtists,
    required this.uniqueAlbums,
    required this.newArtists,
    required this.activeDays,
    required this.currentStreak,
    required this.longestStreak,
    required this.dailyActivity,
    required this.monthlyActivity,
    required this.hourly,
    required this.weekday,
    required this.heatmap,
    required this.topSongs,
    required this.topArtists,
    required this.topAlbums,
    required this.genres,
    required this.recent,
    required this.allTimePlays,
  });

  final StatsPeriod period;
  final int totalPlays;
  final Duration listeningTime;
  final int uniqueSongs;
  final int uniqueArtists;
  final int uniqueAlbums;

  /// Artists whose very first play falls inside the period.
  final int newArtists;
  final int activeDays;
  final int currentStreak;
  final int longestStreak;

  /// Plays per day over the period (the last 90 days when the period is
  /// longer), oldest first, zero days included.
  final List<DayCount> dailyActivity;

  /// Plays per month over the last 12 months, oldest first.
  final List<DayCount> monthlyActivity;

  /// 24 buckets, hour of day.
  final List<int> hourly;

  /// 7 buckets, Monday first.
  final List<int> weekday;

  /// Plays per local day over the last 26 weeks, regardless of the period.
  final Map<DateTime, int> heatmap;
  final List<RankedEntry> topSongs;
  final List<RankedEntry> topArtists;
  final List<RankedEntry> topAlbums;
  final List<GenreShare> genres;
  final List<RecentPlay> recent;
  final int allTimePlays;

  bool get isEmpty => totalPlays == 0;

  int get peakHour => _argMax(hourly);

  int get peakWeekday => _argMax(weekday);

  double get playsPerActiveDay => activeDays == 0 ? 0 : totalPlays / activeDays;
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

/// Consecutive active days ending today (or yesterday: today is not over),
/// and the longest run ever.
({int current, int longest}) computeStreaks(
  Set<DateTime> activeDays,
  DateTime now,
) {
  if (activeDays.isEmpty) return (current: 0, longest: 0);
  final sorted = activeDays.toList()..sort();
  var longest = 1;
  var run = 1;
  for (var i = 1; i < sorted.length; i++) {
    final gap = DateTime.utc(sorted[i].year, sorted[i].month, sorted[i].day)
        .difference(
          DateTime.utc(
            sorted[i - 1].year,
            sorted[i - 1].month,
            sorted[i - 1].day,
          ),
        );
    run = gap.inDays == 1 ? run + 1 : 1;
    if (run > longest) longest = run;
  }
  var cursor = _day(now);
  if (!activeDays.contains(cursor)) {
    cursor = DateTime(cursor.year, cursor.month, cursor.day - 1);
  }
  var current = 0;
  while (activeDays.contains(cursor)) {
    current++;
    cursor = DateTime(cursor.year, cursor.month, cursor.day - 1);
  }
  return (current: current, longest: longest);
}

String _primaryArtist(LibraryItem song) {
  final artists = song.effectiveArtists;
  if (artists.isNotEmpty) return artists.first.name;
  final fallback = song.albumArtist;
  return fallback == null || fallback.isEmpty ? 'Unknown artist' : fallback;
}

String? _primaryArtistId(LibraryItem song) {
  final artists = song.effectiveArtists;
  return artists.isEmpty ? null : artists.first.id;
}

class _Tally {
  _Tally(this.entry);

  final RankedEntry entry;
  int plays = 0;
  Duration listened = Duration.zero;
}

List<RankedEntry> _top(Map<String, _Tally> tallies, {required int limit}) {
  final sorted = tallies.values.toList()
    ..sort((a, b) {
      final byPlays = b.plays.compareTo(a.plays);
      return byPlays != 0
          ? byPlays
          : a.entry.title.toLowerCase().compareTo(b.entry.title.toLowerCase());
    });
  return [
    for (final tally in sorted.take(limit))
      RankedEntry(
        key: tally.entry.key,
        title: tally.entry.title,
        subtitle: tally.entry.subtitle,
        cover: tally.entry.cover,
        artistId: tally.entry.artistId,
        plays: tally.plays,
        listened: tally.listened,
      ),
  ];
}

/// Everything the statistics page shows, derived from the play history.
///
/// [plays] is the whole history (streaks, heatmap and "new artist" detection
/// need more than the selected period); [songs] resolves song ids to the
/// snapshot kept when they were played. Plays whose song is unknown still
/// count towards totals and time-of-day charts.
ListeningStats computeListeningStats({
  required List<PlayRecord> plays,
  required Map<String, LibraryItem> songs,
  required StatsPeriod period,
  required DateTime now,
  int topCount = 10,
}) {
  final today = _day(now);
  final days = period.days;
  final start = days == null
      ? null
      : DateTime(today.year, today.month, today.day - (days - 1));

  final allDays = <DateTime>{};
  final firstArtistPlay = <String, DateTime>{};
  final heatmapStart = DateTime(today.year, today.month, today.day - 26 * 7);
  final heatmap = <DateTime, int>{};

  final ordered = [...plays]..sort((a, b) => a.playedAt.compareTo(b.playedAt));
  for (final play in ordered) {
    final day = _day(play.playedAt);
    allDays.add(day);
    if (!day.isBefore(heatmapStart)) heatmap[day] = (heatmap[day] ?? 0) + 1;
    final song = songs[play.songId];
    if (song != null) {
      firstArtistPlay.putIfAbsent(_primaryArtist(song), () => day);
    }
  }
  final streaks = computeStreaks(allDays, now);

  final inPeriod = [
    for (final play in ordered)
      if (start == null || !_day(play.playedAt).isBefore(start)) play,
  ];

  final hourly = List<int>.filled(24, 0);
  final weekday = List<int>.filled(7, 0);
  final perDay = <DateTime, int>{};
  final songTally = <String, _Tally>{};
  final artistTally = <String, _Tally>{};
  final albumTally = <String, _Tally>{};
  final genreTally = <String, int>{};
  final activeInPeriod = <DateTime>{};
  final uniqueSongs = <String>{};
  var listening = Duration.zero;

  for (final play in inPeriod) {
    final local = play.playedAt.toLocal();
    final day = DateTime(local.year, local.month, local.day);
    activeInPeriod.add(day);
    hourly[local.hour]++;
    weekday[local.weekday - 1]++;
    perDay[day] = (perDay[day] ?? 0) + 1;

    final song = songs[play.songId];
    if (song == null) continue;
    uniqueSongs.add(song.id);
    listening += song.duration;

    songTally.putIfAbsent(
        song.id,
        () => _Tally(
          RankedEntry(
            key: song.id,
            title: song.name,
            subtitle: _primaryArtist(song),
            cover: song,
            artistId: _primaryArtistId(song),
            plays: 0,
          ),
        ),
      )
      ..plays += 1
      ..listened += song.duration;

    final artist = _primaryArtist(song);
    artistTally.putIfAbsent(
        artist,
        () => _Tally(
          RankedEntry(
            key: artist,
            title: artist,
            cover: song,
            artistId: _primaryArtistId(song),
            plays: 0,
          ),
        ),
      )
      ..plays += 1
      ..listened += song.duration;

    final albumName = song.albumName;
    if (albumName != null && albumName.isNotEmpty) {
      final albumKey = song.albumId ?? '$albumName|$artist';
      albumTally.putIfAbsent(
          albumKey,
          () => _Tally(
            RankedEntry(
              key: albumKey,
              title: albumName,
              subtitle: song.albumArtist ?? artist,
              cover: song,
              plays: 0,
            ),
          ),
        )
        ..plays += 1
        ..listened += song.duration;
    }
    for (final genre in song.genres) {
      genreTally[genre] = (genreTally[genre] ?? 0) + 1;
    }
  }

  // Daily series: the period itself, capped to 90 days so bars stay legible.
  final dailySpan = days == null ? 90 : (days > 90 ? 90 : days);
  final daily = [
    for (var i = dailySpan - 1; i >= 0; i--)
      () {
        final day = DateTime(today.year, today.month, today.day - i);
        return DayCount(day, perDay[day] ?? 0);
      }(),
  ];
  // The monthly chart is the long view: it always covers the whole history,
  // whatever period is selected.
  final monthlyAll = <DateTime, int>{};
  for (final play in ordered) {
    final local = play.playedAt.toLocal();
    final month = DateTime(local.year, local.month);
    monthlyAll[month] = (monthlyAll[month] ?? 0) + 1;
  }
  final monthly = [
    for (var i = 11; i >= 0; i--)
      () {
        final month = DateTime(today.year, today.month - i);
        return DayCount(month, monthlyAll[month] ?? 0);
      }(),
  ];

  final genres = genreTally.entries.toList()
    ..sort((a, b) {
      final byPlays = b.value.compareTo(a.value);
      return byPlays != 0 ? byPlays : a.key.compareTo(b.key);
    });

  final recent = <RecentPlay>[];
  for (final play in ordered.reversed) {
    final song = songs[play.songId];
    if (song == null) continue;
    recent.add(RecentPlay(song, play.playedAt));
    if (recent.length == 20) break;
  }

  final newArtists = firstArtistPlay.entries
      .where((e) => start == null || !e.value.isBefore(start))
      .length;

  return ListeningStats(
    period: period,
    totalPlays: inPeriod.length,
    listeningTime: listening,
    uniqueSongs: uniqueSongs.length,
    uniqueArtists: artistTally.length,
    uniqueAlbums: albumTally.length,
    newArtists: start == null ? artistTally.length : newArtists,
    activeDays: activeInPeriod.length,
    currentStreak: streaks.current,
    longestStreak: streaks.longest,
    dailyActivity: daily,
    monthlyActivity: monthly,
    hourly: hourly,
    weekday: weekday,
    heatmap: heatmap,
    topSongs: _top(songTally, limit: topCount),
    topArtists: _top(artistTally, limit: topCount),
    topAlbums: _top(albumTally, limit: topCount),
    genres: [for (final e in genres.take(8)) GenreShare(e.key, e.value)],
    recent: recent,
    allTimePlays: plays.length,
  );
}
