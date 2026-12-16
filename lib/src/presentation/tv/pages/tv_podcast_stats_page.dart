import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/domain/providers/providers.dart';
import 'package:jplayer/src/domain/stats/listening_stats.dart';
import 'package:jplayer/src/l10n/app_language.dart';
import 'package:jplayer/src/presentation/pages/stats/podcast_stats_page.dart';
import 'package:jplayer/src/presentation/tv/tv_tokens.dart';
import 'package:jplayer/src/presentation/tv/widgets/tv_button.dart';

/// Podcast statistics on the TV. The period buttons are the only focusable
/// things: Up and Down scroll the charts, Left and Right pick the period.
class TvPodcastStatsPage extends ConsumerStatefulWidget {
  const TvPodcastStatsPage({super.key});

  @override
  ConsumerState<TvPodcastStatsPage> createState() => _TvPodcastStatsPageState();
}

class _TvPodcastStatsPageState extends ConsumerState<TvPodcastStatsPage> {
  static const _step = 260.0;

  final _scroll = ScrollController();
  StatsPeriod _period = StatsPeriod.month;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent || !_scroll.hasClients) {
      return KeyEventResult.ignored;
    }
    final position = _scroll.position;
    final down = event.logicalKey == LogicalKeyboardKey.arrowDown;
    final up = event.logicalKey == LogicalKeyboardKey.arrowUp;
    if (down && position.pixels < position.maxScrollExtent - 1) {
      _scroll.animateTo(
        (position.pixels + _step).clamp(0, position.maxScrollExtent),
        duration: TvTokens.focusDuration,
        curve: TvTokens.focusCurve,
      );
      return KeyEventResult.handled;
    }
    if (up && position.pixels > 1) {
      _scroll.animateTo(
        (position.pixels - _step).clamp(0, position.maxScrollExtent),
        duration: TvTokens.focusDuration,
        curve: TvTokens.focusCurve,
      );
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final stats = ref.watch(podcastStatsProvider(_period));
    return Focus(
      canRequestFocus: false,
      onKeyEvent: _onKey,
      child: ListView(
        controller: _scroll,
        padding: const EdgeInsets.symmetric(
          horizontal: TvTokens.pagePaddingH,
          vertical: TvTokens.pagePaddingV,
        ),
        children: [
          Text(context.tr('Podcast statistics'), style: TvTokens.title),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final period in StatsPeriod.values)
                TvButton(
                  label: context.tr(period.label),
                  primary: period == _period,
                  autofocus: period == _period,
                  onSelect: () => setState(() => _period = period),
                ),
            ],
          ),
          const SizedBox(height: 20),
          stats.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(48),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (error, _) => Text(
              context.tr('Could not load statistics: {error}', {
                'error': error,
              }),
            ),
            data: (data) => data.allTimeListened == Duration.zero
                ? Text(
                    context.tr(
                      'Listen to an episode: the time you spend on each show '
                      'is recorded on this device and shows up here.',
                    ),
                    style: TvTokens.body,
                  )
                : PodcastStatsBody(stats: data),
          ),
        ],
      ),
    );
  }
}
