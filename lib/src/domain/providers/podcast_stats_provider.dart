import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';
import 'package:jplayer/src/domain/stats/listening_stats.dart';
import 'package:jplayer/src/domain/stats/podcast_stats.dart';

/// Podcast statistics for a period, rebuilt as listening time is recorded.
final podcastStatsProvider = FutureProvider.autoDispose
    .family<PodcastStats, StatsPeriod>((ref, period) async {
      ref.watch(podcastStatsRevisionProvider);
      final repository = ref.watch(podcastRepositoryProvider);
      final listens = await repository.listens();
      final progress = await repository.progress();
      return computePodcastStats(
        listens: listens,
        progress: progress,
        period: period,
        now: DateTime.now(),
      );
    });
