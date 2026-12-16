import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jplayer/src/config/routes.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';
import 'package:jplayer/src/l10n/app_language.dart';
import 'package:jplayer/src/presentation/pages/podcasts/podcast_actions.dart';
import 'package:jplayer/src/presentation/tv/tv_tokens.dart';
import 'package:jplayer/src/presentation/tv/widgets/tv_add_podcast_dialog.dart';
import 'package:jplayer/src/presentation/tv/widgets/tv_button.dart';
import 'package:jplayer/src/presentation/tv/widgets/tv_card.dart';
import 'package:jplayer/src/presentation/tv/widgets/tv_confirm_dialog.dart';
import 'package:jplayer/src/presentation/tv/widgets/tv_podcast_episode_row.dart';
import 'package:jplayer/src/presentation/widgets/podcast/podcast_cover.dart';

/// Podcasts on the TV: subscriptions as a card grid, newest episodes below.
class TvPodcastsPage extends ConsumerWidget {
  const TvPodcastsPage({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    try {
      await ref.read(podcastRepositoryProvider).refreshServer();
    } on Object {
      // The lists still reload from what the server has.
    }
    ref
      ..invalidate(podcastSubscriptionsProvider)
      ..invalidate(podcastNewestProvider);
  }

  Future<void> _remove(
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
    final confirmed = await TvConfirmDialog.show(
      context,
      title: context.tr('Remove podcast?'),
      message: channel.origin == PodcastOrigin.server
          ? context.tr(
              '“{title}” and its downloaded episodes will be deleted from '
              'the server.',
              {'title': channel.title},
            )
          : context.tr(
              '“{title}” and your saved positions for it will be removed '
              'from this device.',
              {'title': channel.title},
            ),
      confirmLabel: context.tr('Remove'),
      confirmIcon: Icons.delete_outline,
    );
    if (!confirmed) return;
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
    final subscriptions = ref.watch(podcastSubscriptionsProvider);
    final newest = ref.watch(podcastNewestProvider);
    final progress = ref.watch(podcastProgressProvider);
    final playingId = ref.watch(currentPodcastEpisodeIdProvider);
    final channels = subscriptions.valueOrNull ?? const <PodcastChannel>[];

    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: TvTokens.pagePaddingH,
        vertical: TvTokens.pagePaddingV,
      ),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(context.tr('Podcasts'), style: TvTokens.title),
            ),
            TvButton(
              label: context.tr('Statistics'),
              icon: Icons.insights_outlined,
              onSelect: () =>
                  unawaited(context.pushNamed(Routes.podcastStats.name)),
            ),
            const SizedBox(width: 10),
            TvButton(
              label: context.tr('Refresh'),
              icon: Icons.refresh,
              onSelect: () => unawaited(_refresh(ref)),
            ),
            const SizedBox(width: 10),
            TvButton(
              label: context.tr('Add podcast'),
              icon: Icons.add,
              primary: true,
              onSelect: () => unawaited(TvAddPodcastDialog.show(context)),
            ),
          ],
        ),
        const SizedBox(height: 24),
        if (subscriptions.isLoading && channels.isEmpty)
          const Padding(
            padding: EdgeInsets.all(48),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (subscriptions.hasError && channels.isEmpty)
          Text(podcastErrorMessage(subscriptions.error!))
        else if (channels.isEmpty)
          Text(
            context.tr(
              'No podcasts yet. Choose “Add podcast” and enter the address of '
              'an RSS feed.',
            ),
            style: TvTokens.body,
          )
        else ...[
          Text(context.tr('Your podcasts'), style: TvTokens.sectionTitle),
          const SizedBox(height: 14),
          Wrap(
            spacing: TvTokens.cardGap,
            runSpacing: 18,
            children: [
              for (final channel in channels)
                TvCard(
                  title: channel.title,
                  subtitle: channel.origin == PodcastOrigin.server
                      ? context.tr('Server')
                      : context.tr('This device'),
                  cover: PodcastCover(
                    url: channel.imageUrl,
                    size: TvTokens.cardWidth,
                    radius: 10,
                  ),
                  onSelect: () => unawaited(
                    context.pushNamed(
                      Routes.podcastChannel.name,
                      extra: {'channel': channel},
                    ),
                  ),
                  onLongSelect: () => unawaited(_remove(context, ref, channel)),
                ),
            ],
          ),
        ],
        const SizedBox(height: 28),
        if (newest.valueOrNull?.isNotEmpty ?? false) ...[
          Text(context.tr('Latest episodes'), style: TvTokens.sectionTitle),
          const SizedBox(height: 8),
          for (final episode in newest.value!.take(8))
            TvPodcastEpisodeRow(
              episode: episode,
              progress: progress[episode.id],
              isPlaying: playingId == episode.id,
              showChannel: true,
              onSelect: () =>
                  unawaited(playPodcastEpisode(context, ref, episode)),
            ),
        ],
      ],
    );
  }
}
