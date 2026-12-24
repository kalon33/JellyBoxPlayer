import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';
import 'package:jplayer/src/l10n/intl_message.dart';
import 'package:jplayer/src/presentation/pages/podcasts/podcast_actions.dart';
import 'package:jplayer/src/presentation/tv/tv_tokens.dart';
import 'package:jplayer/src/presentation/widgets/podcast/podcast_episode_tile.dart';
import 'package:jplayer/src/presentation/tv/widgets/widgets.dart';
import 'package:jplayer/src/presentation/widgets/podcast/podcast_cover.dart';

/// One show on the TV: cover and details on the left, episodes on the right.
class TvPodcastChannelPage extends ConsumerWidget {
  const TvPodcastChannelPage({required this.channel, super.key});

  final PodcastChannel channel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final key = (origin: channel.origin, id: channel.id);
    final loaded = ref.watch(podcastChannelProvider(key));
    final progress = ref.watch(podcastProgressProvider);
    final playingId = ref.watch(currentPodcastEpisodeIdProvider);
    final current = loaded.valueOrNull ?? channel;
    final episodes = current.episodes;
    final unplayed = episodes
        .where((e) => !(progress[e.id]?.played ?? false))
        .length;
    final next = episodes
        .where((e) => e.isPlayable && !(progress[e.id]?.played ?? false))
        .firstOrNull;

    return TvCollectionScaffold(
      cover: PodcastCover(url: current.imageUrl, size: 240, radius: 0),
      title: current.title,
      subtitle: current.origin == PodcastOrigin.local
          ? context.tr('On this device')
          : context.tr('On the server'),
      details: episodes.isEmpty
          ? null
          : Text(
              '${trn(episodes.length, '{count} episode', '{count} episodes')}'
              ' · ${context.tr('{count} unplayed', {'count': unplayed})}',
              style: const TextStyle(fontSize: 14),
            ),
      actions: [
        TvButton(
          label: context.tr('Play next'),
          icon: Icons.play_arrow_rounded,
          primary: true,
          autofocus: true,
          onSelect: next == null
              ? null
              : () => unawaited(
                  playPodcastEpisode(context, ref, next, channel: current),
                ),
        ),
        if (current.description != null)
          TvButton(
            label: context.tr('Description'),
            icon: Icons.notes,
            onSelect: () => unawaited(
              _showText(context, current.title, current.description!),
            ),
          ),
        TvButton(
          label: context.tr('Reload'),
          icon: Icons.refresh,
          onSelect: () => ref.invalidate(podcastChannelProvider(key)),
        ),
      ],
      body: loaded.isLoading && episodes.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : loaded.hasError && episodes.isEmpty
          ? Center(child: Text(podcastErrorMessage(loaded.error!)))
          : episodes.isEmpty
          ? Center(child: Text(context.tr('No episodes in this feed yet.')))
          : ListView.builder(
              padding: const EdgeInsets.only(right: TvTokens.pagePaddingH),
              itemCount: episodes.length,
              itemBuilder: (context, index) {
                final episode = episodes[index];
                final played = progress[episode.id]?.played ?? false;
                return TvPodcastEpisodeRow(
                  episode: episode,
                  progress: progress[episode.id],
                  isPlaying: playingId == episode.id,
                  onSelect: () => unawaited(
                    playPodcastEpisode(context, ref, episode, channel: current),
                  ),
                  // Long press: the full description, with the played toggle.
                  onLongSelect: () => unawaited(
                    _showEpisode(context, ref, episode, played),
                  ),
                );
              },
            ),
    );
  }
}

Future<void> _showText(BuildContext context, String title, String text) =>
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: SizedBox(
          width: 640,
          child: SingleChildScrollView(child: Text(text)),
        ),
        actions: [
          TextButton(
            autofocus: true,
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.tr('Close')),
          ),
        ],
      ),
    );

Future<void> _showEpisode(
  BuildContext context,
  WidgetRef ref,
  PodcastEpisode episode,
  bool played,
) => showDialog<void>(
  context: context,
  builder: (dialogContext) => AlertDialog(
    title: Text(episode.title),
    content: SizedBox(
      width: 640,
      child: SingleChildScrollView(
        child: Text(episode.description ?? ''),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () {
          Navigator.of(dialogContext).pop();
          unawaited(
            handlePodcastEpisodeAction(
              context,
              ref,
              episode,
              played
                  ? PodcastEpisodeAction.markUnplayed
                  : PodcastEpisodeAction.markPlayed,
            ),
          );
        },
        child: Text(
          context.tr(played ? 'Mark as unplayed' : 'Mark as played'),
        ),
      ),
      TextButton(
        autofocus: true,
        onPressed: () => Navigator.of(dialogContext).pop(),
        child: Text(context.tr('Close')),
      ),
    ],
  ),
);
