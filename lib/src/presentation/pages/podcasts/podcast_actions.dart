import 'package:jplayer/src/l10n/intl_message.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/data/podcasts/podcast_rss_parser.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/providers/download_manager_provider.dart';
import 'package:jplayer/src/domain/providers/playback_provider.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';
import 'package:jplayer/src/presentation/widgets/podcast/podcast_episode_tile.dart';

String podcastErrorMessage(Object error) {
  if (error is PodcastFeedException) return tr(error.message);
  if (error is DioException) {
    final status = error.response?.statusCode;
    if (status == 409) return tr('Only server administrators can do that.');
    return status == null
        ? tr('Could not reach the server.')
        : tr('The server answered HTTP {status}.', {'status': status});
  }
  return tr('Something went wrong.');
}

void showPodcastMessage(BuildContext context, String message) {
  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// The id of the podcast episode the player is on, if it is one.
final currentPodcastEpisodeIdProvider = Provider<String?>((ref) {
  return ref.watch(
    playbackProvider.select((state) {
      final index = state.currentMediaIndex;
      final song = index == null ? null : state.songs.elementAtOrNull(index);
      return song?.podcastEpisodeId;
    }),
  );
});

Future<void> playPodcastEpisode(
  BuildContext context,
  WidgetRef ref,
  PodcastEpisode episode, {
  PodcastChannel? channel,
}) async {
  try {
    await ref.read(podcastPlayerProvider).play(episode, channel: channel);
  } on Object catch (error) {
    showPodcastMessage(context, podcastErrorMessage(error));
  }
}

Future<void> handlePodcastEpisodeAction(
  BuildContext context,
  WidgetRef ref,
  PodcastEpisode episode,
  PodcastEpisodeAction action, {
  VoidCallback? onChanged,
}) async {
  final progress = ref.read(podcastProgressProvider.notifier);
  final repository = ref.read(podcastRepositoryProvider);
  try {
    switch (action) {
      case PodcastEpisodeAction.markPlayed:
        await progress.markPlayed(episode, played: true);
      case PodcastEpisodeAction.markUnplayed:
        await progress.markPlayed(episode, played: false);
      case PodcastEpisodeAction.download:
        await repository.download(episode);
        showPodcastMessage(
          context,
          context.tr('The server will download this episode.'),
        );
        onChanged?.call();
      case PodcastEpisodeAction.deleteDownload:
        await repository.deleteDownload(episode);
        onChanged?.call();
      case PodcastEpisodeAction.downloadToDevice:
        await ref
            .read(downloadManagerProvider)
            .downloadSong(episode.toLibraryItem());
        onChanged?.call();
      case PodcastEpisodeAction.deleteFromDevice:
        await ref
            .read(downloadManagerProvider)
            .deleteSong(podcastEpisodeDeviceId(episode));
        onChanged?.call();
    }
  } on Object catch (error) {
    showPodcastMessage(context, podcastErrorMessage(error));
  }
}
