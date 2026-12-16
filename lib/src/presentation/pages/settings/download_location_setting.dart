import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/domain/providers/providers.dart';
import 'package:jplayer/src/l10n/app_language.dart';
import 'package:jplayer/src/presentation/pages/queue_cache_page.dart';
import 'package:jplayer/src/presentation/pages/settings/settings_controls.dart';
import 'package:jplayer/src/presentation/widgets/widgets.dart';

class DownloadLocationSetting extends ConsumerWidget {
  const DownloadLocationSetting({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = ref.watch(downloadLocationProvider);
    final loaded = ref.watch(removableVolumesProvider).valueOrNull;
    final volumes = loaded ?? const [];
    final note = context.tr(
      'You can change this only when you have no downloads.',
    );
    if (volumes.isEmpty && location.isEmpty) return const SizedBox.shrink();

    final options = <String, String>{
      '': context.tr('Internal storage'),
      for (final volume in volumes)
        volume.path: volume.label ?? context.tr('SD card'),
      if (location.isNotEmpty && !volumes.any((v) => v.path == location))
        location: loaded == null
            ? context.tr('SD card')
            : context.tr('SD card (missing)'),
    };
    final current = volumes.where((v) => v.path == location).firstOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        SettingDropdown<String>(
          label: context.tr('Download to'),
          value: location,
          options: options,
          width: 180,
          onChanged: (next) {
            if (next == location) return;
            unawaited(_change(context, ref, next, options[next]!));
          },
        ),
        SettingNote(
          current == null
              ? note
              : context.tr('{free} free of {total}. {note}', {
                  'free': QueueCachePage.formatBytes(current.freeBytes),
                  'total': QueueCachePage.formatBytes(current.totalBytes),
                  'note': note,
                }),
        ),
      ],
    );
  }

  Future<void> _change(
    BuildContext context,
    WidgetRef ref,
    String location,
    String name,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await ref
        .read(downloadLocationSwitcherProvider)
        .switchTo(location);
    if (!context.mounted) return;
    switch (result) {
      case LocationChange.switched:
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              context.tr('New downloads are saved to {name}', {'name': name}),
            ),
          ),
        );
      case LocationChange.downloading:
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              context.tr('Wait for the current downloads to finish first'),
            ),
          ),
        );
      case LocationChange.hasDownloads:
        await showAppDialog<void>(
          context,
          builder: (context) => AlertDialog.adaptive(
            title: Text(
              context.tr('Remove your downloads first'),
              textAlign: TextAlign.center,
            ),
            content: Text(
              context.tr(
                'Downloads can be saved to {name} only when there are no '
                'downloads on this device, including downloads from your '
                'other servers and accounts. Remove them, then change this '
                'setting.',
                {'name': name},
              ),
              textAlign: TextAlign.center,
            ),
            actions: [
              AdaptiveDialogAction(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
    }
  }
}
