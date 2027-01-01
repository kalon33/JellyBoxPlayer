import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/domain/providers/app_settings_provider.dart';
import 'package:jplayer/src/domain/providers/download_manager_provider.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';
import 'package:jplayer/src/providers/connectivity_provider.dart';

/// Re-reads the podcast feeds once in a while, and saves the newest unheard
/// episodes on this device when the user asked for that.
class PodcastAutoRefresh extends ConsumerStatefulWidget {
  const PodcastAutoRefresh({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<PodcastAutoRefresh> createState() =>
      _PodcastAutoRefreshState();
}

class _PodcastAutoRefreshState extends ConsumerState<PodcastAutoRefresh> {
  Timer? _timer;
  bool _running = false;

  static Duration? _intervalOf(Object? value) => switch (value) {
    '1h' => const Duration(hours: 1),
    '6h' => const Duration(hours: 6),
    '12h' => const Duration(hours: 12),
    '24h' => const Duration(hours: 24),
    _ => null,
  };

  @override
  void initState() {
    super.initState();
    ref.listenManual(
      appSettingsProvider.select(
        (settings) => settings[AppSetting.podcastAutoRefresh],
      ),
      (_, value) => _schedule(value),
      fireImmediately: true,
    );
  }

  void _schedule(Object? value) {
    _timer?.cancel();
    final duration = _intervalOf(value);
    _timer = duration == null
        ? null
        : Timer.periodic(duration, (_) => unawaited(_run()));
  }

  Future<void> _run() async {
    if (_running || !mounted) return;
    if (ref.read(isOfflineProvider)) return;
    _running = true;
    try {
      final repository = ref.read(podcastRepositoryProvider);
      unawaited(repository.refreshServer());
      ref.invalidate(podcastSubscriptionsProvider);
      ref.invalidate(podcastNewestProvider);
      if (!ref.read(settingProvider(AppSetting.podcastAutoDownload))) return;
      final newest = await repository.newest(count: 10);
      final progress = await repository.progress();
      final manager = ref.read(downloadManagerProvider);
      var started = 0;
      for (final episode in newest) {
        if (started >= 3) break;
        if (!podcastEpisodeDownloadable(episode)) continue;
        if (progress[episode.id]?.played ?? false) continue;
        final id = podcastEpisodeDeviceId(episode);
        if (await ref.read(podcastEpisodeDownloadedProvider(id).future)) {
          continue;
        }
        await manager.downloadSong(episode.toLibraryItem());
        started++;
      }
    } on Object {
      // Checking feeds is best effort; the next tick tries again.
    } finally {
      _running = false;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
