import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/core/downloads/download_paths.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/providers/providers.dart';
import 'package:jplayer/src/providers/connectivity_provider.dart';
import 'package:jplayer/src/providers/image_service_provider.dart';
import 'package:jplayer/src/l10n/app_language.dart';

ImageProvider pinnedItemCover(
  WidgetRef ref,
  PinnedItem pin, {
  required int size,
}) {
  final local = DownloadPaths.coverFile(pin.itemId)?.uri;
  return ref
      .read(imageServiceProvider)
      .artworkImage(local ?? pin.imageUrl, size: size);
}

String pinnedItemKindLabel(ItemKind kind) => switch (kind) {
  ItemKind.song => tr('Song'),
  ItemKind.album => tr('Album'),
  ItemKind.artist => tr('Artist'),
  ItemKind.playlist => tr('Playlist'),
  _ => '',
};

Future<LibraryItem?> resolvePinnedItem(
  WidgetRef ref,
  PinnedItem pin, {
  void Function(String message)? notify,
}) async {
  notify ??= (_) {};
  if (ref.read(isOfflineProvider)) {
    notify(tr('Not available offline'));
    return null;
  }
  try {
    return await ref
        .read(libraryActionsProvider)
        .lookup(pin.itemId, kind: pin.kind);
  } on Object {
    notify(tr('Could not open "{name}"', {'name': pin.name}));
    return null;
  }
}

Future<void> playResolvedPinnedItem(
  WidgetRef ref,
  LibraryItem item, {
  void Function(String message)? notify,
}) async {
  final notifier = ref.read(setPlaybackProvider.notifier);
  try {
    final result = await switch (item.kind) {
      ItemKind.album => notifier.playAlbum(item),
      ItemKind.artist => notifier.playArtist(item),
      ItemKind.playlist => notifier.playPlaylist(item),
      ItemKind.song => notifier.playSongs(item, [item]),
      _ => Future.value(SetPlaybackResult.busy),
    };
    if (result == SetPlaybackResult.empty) {
      notify?.call('Nothing to play in "${item.name}"');
    }
  } on Object {
    notify?.call('Could not start playing "${item.name}"');
  }
}
