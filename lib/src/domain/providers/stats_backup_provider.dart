import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/data/providers/download_database_provider.dart';
import 'package:jplayer/src/data/storages/stats_backup.dart';
import 'package:jplayer/src/domain/providers/on_repeat_provider.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';

/// Writes the statistics to the backup file shortly after they change, and
/// restores them once when the local database starts out empty.
final statsBackupSyncProvider = Provider<void>((ref) {
  final store = StatsBackupStore(ref.watch(downloadDatabaseProvider));
  Timer? timer;
  ref.onDispose(() => timer?.cancel());
  void schedule() {
    timer?.cancel();
    timer = Timer(const Duration(seconds: 30), () => unawaited(store.export()));
  }

  unawaited(
    store.importIfEmpty().then((restored) {
      if (!restored) return;
      ref.read(playHistoryChangedProvider.notifier).state++;
      ref.read(podcastStatsRevisionProvider.notifier).state++;
    }),
  );
  ref.listen(playHistoryChangedProvider, (_, _) => schedule());
  ref.listen(podcastStatsRevisionProvider, (_, _) => schedule());
});
