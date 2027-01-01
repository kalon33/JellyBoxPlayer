import 'package:jplayer/src/l10n/intl_message.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jplayer/src/config/routes.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';
import 'package:jplayer/src/presentation/pages/podcasts/add_podcast_dialog.dart';
import 'package:jplayer/src/presentation/pages/podcasts/podcast_actions.dart';
import 'package:jplayer/src/presentation/themes/app_colors.dart';
import 'package:jplayer/src/presentation/utils/utils.dart';
import 'package:jplayer/src/presentation/widgets/podcast/podcast_cover.dart';
import 'package:jplayer/src/presentation/widgets/podcast/podcast_episode_tile.dart';
import 'package:jplayer/src/presentation/widgets/scrollable_page_scaffold.dart';
import 'package:jplayer/src/presentation/widgets/section_heading.dart';

class PodcastsPage extends ConsumerWidget {
  const PodcastsPage({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    try {
      await ref.read(podcastRepositoryProvider).refreshServer();
    } on Object {
      // The lists below still reload from what the server has.
    }
    ref
      ..invalidate(podcastSubscriptionsProvider)
      ..invalidate(podcastNewestProvider);
  }

  Future<void> _confirmRemove(
    BuildContext context,
    WidgetRef ref,
    PodcastChannel channel,
  ) async {
    if (channel.origin == PodcastOrigin.server &&
        !(ref.read(podcastCanManageProvider).valueOrNull ?? true)) {
      showPodcastMessage(
        context,
        context.tr('Only server administrators can do that.'),
      );
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.tr('Remove podcast?')),
        content: Text(
          channel.origin == PodcastOrigin.server
              ? context.tr(
                  '“{title}” and its downloaded episodes will be deleted '
                  'from the server.',
                  {'title': channel.title},
                )
              : context.tr(
                  '“{title}” and your saved positions for it will be '
                  'removed from this device.',
                  {'title': channel.title},
                ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.tr('Cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.tr('Remove')),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ref.read(podcastRepositoryProvider).remove(channel);
      ref
        ..invalidate(podcastSubscriptionsProvider)
        ..invalidate(podcastNewestProvider);
      await ref.read(podcastProgressProvider.notifier).reload();
    } on Object catch (error) {
      if (context.mounted) {
        showPodcastMessage(context, podcastErrorMessage(error));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final device = DeviceType.fromScreenSize(MediaQuery.sizeOf(context));
    final pad = device.isMobile ? 16.0 : 30.0;
    final colors = AppColors.from(context);
    final subscriptions = ref.watch(podcastSubscriptionsProvider);
    final newest = ref.watch(podcastNewestProvider);
    final progress = ref.watch(podcastProgressProvider);
    final playingId = ref.watch(currentPodcastEpisodeIdProvider);
    final serverSupported = ref.watch(podcastServerSupportedProvider);
    final canManage = ref.watch(podcastCanManageProvider).valueOrNull ?? true;
    final hasServerPodcastApi = ref
        .watch(podcastRepositoryProvider)
        .hasServerApi;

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
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    context.tr('Podcasts'),
                    style: TextStyle(
                      fontSize: device.isMobile ? 28 : 36,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: context.tr('Statistics'),
                  onPressed: () =>
                      unawaited(context.pushNamed(Routes.podcastStats.name)),
                  icon: const Icon(Icons.insights_outlined),
                ),
                IconButton(
                  tooltip: context.tr('Refresh'),
                  onPressed: () => _refresh(ref),
                  icon: const Icon(Icons.refresh),
                ),
                IconButton.filledTonal(
                  tooltip: context.tr('Add podcast'),
                  onPressed: () => showAddPodcastDialog(context),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
        ),
        if (hasServerPodcastApi && serverSupported.valueOrNull == false)
          SliverPadding(
            padding: EdgeInsets.fromLTRB(pad, 12, pad, 0),
            sliver: SliverToBoxAdapter(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.card,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline, color: colors.muted, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          context.tr(
                            'Your server has no podcast provider (Navidrome '
                            'needs a podcast plugin). Feeds you add here are '
                            'stored on this device and played straight from '
                            'their source.',
                          ),
                          style: TextStyle(color: colors.muted, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ...subscriptions.when(
          loading: () => [
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: CircularProgressIndicator()),
            ),
          ],
          error: (error, _) => [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(podcastErrorMessage(error)),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: () =>
                            ref.invalidate(podcastSubscriptionsProvider),
                        child: Text(context.tr('Try again')),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
          data: (channels) => channels.isEmpty
              ? [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: _EmptyState(
                      onAdd: () => showAddPodcastDialog(context),
                    ),
                  ),
                ]
              : [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(pad, 24, pad, 4),
                    sliver: SliverToBoxAdapter(
                      child: SectionHeading(
                        label: context.tr('Latest episodes'),
                        fontSize: 20,
                      ),
                    ),
                  ),
                  ...newest.when(
                    loading: () => [
                      const SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                      ),
                    ],
                    error: (error, _) => [
                      SliverPadding(
                        padding: EdgeInsets.symmetric(horizontal: pad),
                        sliver: SliverToBoxAdapter(
                          child: Text(podcastErrorMessage(error)),
                        ),
                      ),
                    ],
                    data: (episodes) => [
                      SliverPadding(
                        padding: EdgeInsets.symmetric(horizontal: pad),
                        sliver: SliverList.builder(
                          itemCount: episodes.length,
                          itemBuilder: (context, index) {
                            final episode = episodes[index];
                            return PodcastEpisodeTile(
                              episode: episode,
                              progress: progress[episode.id],
                              showCover: true,
                              showDescription: false,
                              isPlaying: playingId == episode.id,
                              canManageServer: canManage,
                              downloaded:
                                  ref
                                      .watch(
                                        podcastEpisodeDownloadedProvider(
                                          podcastEpisodeDeviceId(episode),
                                        ),
                                      )
                                      .valueOrNull ??
                                  false,
                              onPlay: () =>
                                  playPodcastEpisode(context, ref, episode),
                              onAction: (action) => handlePodcastEpisodeAction(
                                context,
                                ref,
                                episode,
                                action,
                                onChanged: () =>
                                    ref.invalidate(podcastNewestProvider),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(pad, 24, pad, 12),
                    sliver: SliverToBoxAdapter(
                      child: SectionHeading(
                        label: context.tr('Subscriptions'),
                        fontSize: 20,
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: pad),
                    sliver: SliverGrid.builder(
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 190,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 0.78,
                          ),
                      itemCount: channels.length,
                      itemBuilder: (context, index) => _ChannelCard(
                        channel: channels[index],
                        onTap: () => context.pushNamed(
                          Routes.podcastChannel.name,
                          extra: {'channel': channels[index]},
                        ),
                        onRemove: () =>
                            _confirmRemove(context, ref, channels[index]),
                      ),
                    ),
                  ),
                ],
        ),
      ],
    );
  }
}

class _ChannelCard extends StatelessWidget {
  const _ChannelCard({
    required this.channel,
    required this.onTap,
    required this.onRemove,
  });

  final PodcastChannel channel;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.from(context);
    final local = channel.origin == PodcastOrigin.local;
    return InkWell(
      onTap: onTap,
      onLongPress: onRemove,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) => Stack(
                children: [
                  PodcastCover(
                    url: channel.imageUrl,
                    size: constraints.maxWidth,
                  ),
                  Positioned(
                    right: 4,
                    top: 4,
                    child: Material(
                      color: Colors.black54,
                      shape: const CircleBorder(),
                      child: PopupMenuButton<void>(
                        tooltip: context.tr('Podcast options'),
                        iconSize: 18,
                        padding: EdgeInsets.zero,
                        icon: const Icon(Icons.more_horiz, color: Colors.white),
                        itemBuilder: (_) => [
                          PopupMenuItem<void>(
                            onTap: onRemove,
                            child: Text(context.tr('Remove')),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            channel.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          Row(
            children: [
              Icon(
                local ? Icons.smartphone_outlined : Icons.dns_outlined,
                size: 13,
                color: colors.muted,
              ),
              const SizedBox(width: 4),
              Text(
                local ? context.tr('This device') : context.tr('Server'),
                style: TextStyle(fontSize: 12, color: colors.muted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.from(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.podcasts, size: 64, color: colors.muted),
            const SizedBox(height: 16),
            Text(
              context.tr('No podcasts yet'),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              context.tr(
                'Add an RSS feed to follow a show. Your place in each '
                'episode is saved automatically.',
              ),
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.muted),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: Text(context.tr('Add a podcast')),
            ),
          ],
        ),
      ),
    );
  }
}
