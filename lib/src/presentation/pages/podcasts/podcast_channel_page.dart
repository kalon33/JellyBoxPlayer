import 'package:jplayer/src/l10n/intl_message.dart';
import 'package:flutter/material.dart';
import 'package:jplayer/src/presentation/widgets/podcast/expandable_description.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';
import 'package:jplayer/src/presentation/pages/podcasts/podcast_actions.dart';
import 'package:jplayer/src/presentation/themes/app_colors.dart';
import 'package:jplayer/src/presentation/utils/utils.dart';
import 'package:jplayer/src/presentation/widgets/page_back_button.dart';
import 'package:jplayer/src/presentation/widgets/podcast/podcast_cover.dart';
import 'package:jplayer/src/presentation/widgets/podcast/podcast_episode_tile.dart';
import 'package:jplayer/src/presentation/widgets/scrollable_page_scaffold.dart';

class PodcastChannelPage extends ConsumerWidget {
  const PodcastChannelPage({required this.channel, super.key});

  final PodcastChannel channel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final device = DeviceType.fromScreenSize(MediaQuery.sizeOf(context));
    final pad = device.isMobile ? 16.0 : 30.0;
    final colors = AppColors.from(context);
    final key = (origin: channel.origin, id: channel.id);
    final loaded = ref.watch(podcastChannelProvider(key));
    final progress = ref.watch(podcastProgressProvider);
    final playingId = ref.watch(currentPodcastEpisodeIdProvider);
    final current = loaded.valueOrNull ?? channel;
    final episodes = current.episodes;
    final unplayed = episodes
        .where((e) => !(progress[e.id]?.played ?? false))
        .length;

    return ScrollablePageScaffold(
      useGradientBackground: true,
      contentPadding: EdgeInsets.only(
        top: MediaQuery.paddingOf(context).top + 12,
        bottom: 30,
      ),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: pad),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const PageBackButton(),
                    const Spacer(),
                    IconButton(
                      tooltip: context.tr('Reload episodes'),
                      onPressed: () =>
                          ref.invalidate(podcastChannelProvider(key)),
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PodcastCover(
                      url: current.imageUrl,
                      size: device.isMobile ? 112 : 160,
                      radius: 14,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            current.title,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: device.isMobile ? 22 : 30,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            [
                              if (episodes.isNotEmpty)
                                trn(
                                  episodes.length,
                                  '{count} episode',
                                  '{count} episodes',
                                ),
                              if (episodes.isNotEmpty)
                                context.tr('{count} unplayed', {
                                  'count': unplayed,
                                }),
                              if (current.origin == PodcastOrigin.local)
                                context.tr('On this device')
                              else
                                context.tr('On the server'),
                            ].join(' · '),
                            style: TextStyle(color: colors.muted),
                          ),
                          if (current.description != null) ...[
                            const SizedBox(height: 8),
                            ExpandableDescription(
                              text: current.description!,
                              collapsedLines: device.isMobile ? 3 : 5,
                              style: TextStyle(
                                color: colors.muted,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
        if (loaded.isLoading && episodes.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: CircularProgressIndicator()),
          )
        else if (loaded.hasError && episodes.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(podcastErrorMessage(loaded.error!)),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () =>
                          ref.invalidate(podcastChannelProvider(key)),
                      child: Text(context.tr('Try again')),
                    ),
                  ],
                ),
              ),
            ),
          )
        else if (episodes.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(context.tr('No episodes in this feed yet.')),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: pad),
            sliver: SliverList.separated(
              itemCount: episodes.length,
              separatorBuilder: (_, _) =>
                  Divider(height: 1, color: colors.card),
              itemBuilder: (context, index) {
                final episode = episodes[index];
                return PodcastEpisodeTile(
                  episode: episode,
                  progress: progress[episode.id],
                  isPlaying: playingId == episode.id,
                  canManageServer:
                      ref.watch(podcastCanManageProvider).valueOrNull ?? true,
                  downloaded:
                      ref
                          .watch(
                            podcastEpisodeDownloadedProvider(
                              podcastEpisodeDeviceId(episode),
                            ),
                          )
                          .valueOrNull ??
                      false,
                  onPlay: () => playPodcastEpisode(
                    context,
                    ref,
                    episode,
                    channel: current,
                  ),
                  onAction: (action) => handlePodcastEpisodeAction(
                    context,
                    ref,
                    episode,
                    action,
                    onChanged: () =>
                        ref.invalidate(podcastChannelProvider(key)),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
