import 'package:jplayer/src/l10n/intl_message.dart';
import 'package:flutter/material.dart';
import 'package:jplayer/src/presentation/widgets/podcast/expandable_description.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/presentation/themes/app_colors.dart';
import 'package:jplayer/src/presentation/widgets/podcast/podcast_cover.dart';
import 'package:jplayer/src/presentation/widgets/podcast/podcast_format.dart';

enum PodcastEpisodeAction {
  markPlayed,
  markUnplayed,
  download,
  deleteDownload,
  downloadToDevice,
  deleteFromDevice,
}

class PodcastEpisodeTile extends StatelessWidget {
  const PodcastEpisodeTile({
    required this.episode,
    required this.progress,
    required this.onPlay,
    required this.onAction,
    this.showCover = false,
    this.showDescription = true,
    this.isPlaying = false,
    this.canManageServer = true,
    this.downloaded = false,
    super.key,
  });

  final PodcastEpisode episode;
  final PodcastProgress? progress;
  final VoidCallback onPlay;
  final ValueChanged<PodcastEpisodeAction> onAction;
  final bool showCover;
  final bool showDescription;
  final bool isPlaying;

  /// Offer the server-side download / delete entries.
  final bool canManageServer;

  /// Whether the episode's audio is saved on this device.
  final bool downloaded;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.from(context);
    final theme = Theme.of(context);
    final played = progress?.played ?? false;
    final fraction = progress?.resumable ?? false ? progress?.fraction : null;
    final remaining = progress != null && progress!.resumable
        ? progress!.duration - progress!.position
        : null;
    final server = episode.origin == PodcastOrigin.server;
    final status = episode.status;
    final pending = server && !episode.isPlayable;
    final downloadable = episode.origin == PodcastOrigin.local
        ? episode.audioUrl != null
        : episode.streamId != null;

    final meta = [
      if (showCover && episode.channelTitle != null) episode.channelTitle!,
      formatPodcastDate(episode.publishedAt),
      if (remaining != null && remaining > Duration.zero)
        context.tr('{time} left', {'time': formatPodcastDuration(remaining)})
      else
        formatPodcastDuration(episode.duration),
    ].where((part) => part.isNotEmpty).join(' · ');

    return InkWell(
      onTap: pending ? null : onPlay,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showCover) ...[
              PodcastCover(url: episode.imageUrl, size: 56),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (played)
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: Icon(
                            Icons.check_circle,
                            size: 16,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      Expanded(
                        child: Text(
                          episode.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: played
                                ? colors.muted
                                : (isPlaying
                                      ? theme.colorScheme.primary
                                      : null),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    meta,
                    style: TextStyle(fontSize: 12.5, color: colors.muted),
                  ),
                  if (showDescription && episode.description != null) ...[
                    const SizedBox(height: 4),
                    ExpandableDescription(
                      text: episode.description!,
                      collapsedLines: 2,
                      style: TextStyle(fontSize: 13, color: colors.muted),
                    ),
                  ],
                  if (fraction != null) ...[
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: LinearProgressIndicator(
                        value: fraction,
                        minHeight: 3,
                        backgroundColor: colors.card,
                      ),
                    ),
                  ],
                  if (pending)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        switch (status) {
                          PodcastEpisodeStatus.downloading => context.tr(
                            'The server is downloading this episode…',
                          ),
                          PodcastEpisodeStatus.error =>
                            episode.errorMessage ??
                                context.tr('Download failed on server'),
                          _ => context.tr('Not available on the server'),
                        },
                        style: TextStyle(
                          fontSize: 12.5,
                          color: status == PodcastEpisodeStatus.error
                              ? theme.colorScheme.error
                              : colors.muted,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            if (downloaded && !pending)
              Padding(
                padding: const EdgeInsets.only(right: 2),
                child: Icon(
                  Icons.download_done,
                  size: 20,
                  color: colors.muted,
                ),
              ),
            if (!pending)
              IconButton(
                tooltip: progress?.resumable ?? false
                    ? context.tr('Resume')
                    : context.tr('Play'),
                onPressed: onPlay,
                icon: Icon(
                  isPlaying ? Icons.graphic_eq : Icons.play_circle_fill,
                  size: 34,
                  color: theme.colorScheme.primary,
                ),
              ),
            PopupMenuButton<PodcastEpisodeAction>(
              tooltip: context.tr('Episode options'),
              icon: Icon(Icons.more_vert, color: colors.muted),
              onSelected: onAction,
              itemBuilder: (_) => [
                if (played || (progress?.resumable ?? false))
                  PopupMenuItem(
                    value: PodcastEpisodeAction.markUnplayed,
                    child: Text(context.tr('Mark as unplayed')),
                  ),
                if (!played)
                  PopupMenuItem(
                    value: PodcastEpisodeAction.markPlayed,
                    child: Text(context.tr('Mark as played')),
                  ),
                if (server &&
                    canManageServer &&
                    (status == PodcastEpisodeStatus.newEpisode ||
                        status == PodcastEpisodeStatus.skipped ||
                        status == PodcastEpisodeStatus.deleted ||
                        status == PodcastEpisodeStatus.error))
                  PopupMenuItem(
                    value: PodcastEpisodeAction.download,
                    child: Text(context.tr('Download on server')),
                  ),
                if (server &&
                    canManageServer &&
                    status == PodcastEpisodeStatus.completed)
                  PopupMenuItem(
                    value: PodcastEpisodeAction.deleteDownload,
                    child: Text(context.tr('Delete from server')),
                  ),
                if (downloadable && !downloaded)
                  PopupMenuItem(
                    value: PodcastEpisodeAction.downloadToDevice,
                    child: Text(context.tr('Download to this device')),
                  ),
                if (downloadable && downloaded)
                  PopupMenuItem(
                    value: PodcastEpisodeAction.deleteFromDevice,
                    child: Text(context.tr('Remove from this device')),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
