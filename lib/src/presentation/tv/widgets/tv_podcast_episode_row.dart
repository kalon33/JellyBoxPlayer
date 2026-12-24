import 'package:flutter/material.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/l10n/intl_message.dart';
import 'package:jplayer/src/presentation/tv/tv_tokens.dart';
import 'package:jplayer/src/presentation/tv/widgets/tv_focusable.dart';
import 'package:jplayer/src/presentation/widgets/podcast/podcast_format.dart';

/// One episode in a TV list: title, date and length, with a progress bar when
/// the listener stopped halfway.
class TvPodcastEpisodeRow extends StatelessWidget {
  const TvPodcastEpisodeRow({
    required this.episode,
    required this.onSelect,
    this.progress,
    this.isPlaying = false,
    this.showChannel = false,
    this.onLongSelect,
    this.autofocus = false,
    super.key,
  });

  final PodcastEpisode episode;
  final PodcastProgress? progress;
  final bool isPlaying;
  final bool showChannel;
  final VoidCallback onSelect;
  final VoidCallback? onLongSelect;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final played = progress?.played ?? false;
    final resumable = progress?.resumable ?? false;
    final remaining = resumable
        ? progress!.duration - progress!.position
        : Duration.zero;
    final meta = [
      if (showChannel && episode.channelTitle != null) episode.channelTitle!,
      formatPodcastDate(episode.publishedAt),
      if (remaining > Duration.zero)
        context.tr('{time} left', {'time': formatPodcastDuration(remaining)})
      else
        formatPodcastDuration(episode.duration),
    ].where((part) => part.isNotEmpty).join(' · ');

    return TvFocusable(
      onSelect: episode.isPlayable ? onSelect : null,
      onLongSelect: onLongSelect,
      autofocus: autofocus,
      debugLabel: 'episode:${episode.title}',
      builder: (context, focused) {
        final muted = focused ? Colors.white70 : Colors.white60;
        return AnimatedContainer(
          duration: TvTokens.focusDuration,
          curve: TvTokens.focusCurve,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: focused
                ? TvTokens.listFocus(context)
                : (isPlaying ? Colors.white10 : Colors.transparent),
            borderRadius: TvTokens.cardRadius,
          ),
          child: Row(
            children: [
              Icon(
                isPlaying
                    ? Icons.graphic_eq
                    : (played
                          ? Icons.check_circle_outline
                          : Icons.play_circle_outline),
                color: isPlaying ? (focused ? Colors.white : accent) : muted,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      episode.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: played && !focused ? Colors.white54 : null,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      meta,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: muted),
                    ),
                    if (resumable && progress?.fraction != null) ...[
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: progress!.fraction,
                          minHeight: 3,
                          backgroundColor: Colors.white12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
