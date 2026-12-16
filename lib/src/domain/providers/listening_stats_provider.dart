import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/data/providers/play_history_database_provider.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/providers/on_repeat_provider.dart';
import 'package:jplayer/src/domain/stats/listening_stats.dart';

/// Statistics for a period, rebuilt whenever a new play is recorded.
final listeningStatsProvider = FutureProvider.autoDispose
    .family<ListeningStats, StatsPeriod>((ref, period) async {
      ref.watch(playHistoryChangedProvider);
      final database = ref.watch(playHistoryDatabaseProvider);
      final plays = await database.allPlays();
      final songs = await database.playedSongsChunked(
        plays.map((play) => play.songId),
      );
      songs.removeWhere((_, song) => song.isPodcastEpisode);
      return computeListeningStats(
        plays: plays,
        songs: songs,
        period: period,
        now: DateTime.now(),
      );
    });
