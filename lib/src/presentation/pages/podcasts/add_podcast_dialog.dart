import 'package:jplayer/src/l10n/intl_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/data/podcasts/podcast_repository.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';
import 'package:jplayer/src/presentation/pages/podcasts/podcast_actions.dart';

/// Asks for an RSS address and subscribes. Returns true when a feed was added.
Future<bool> showAddPodcastDialog(BuildContext context) async {
  final added = await showDialog<bool>(
    context: context,
    builder: (_) => const _AddPodcastDialog(),
  );
  return added ?? false;
}

class _AddPodcastDialog extends ConsumerStatefulWidget {
  const _AddPodcastDialog();

  @override
  ConsumerState<_AddPodcastDialog> createState() => _AddPodcastDialogState();
}

class _AddPodcastDialogState extends ConsumerState<_AddPodcastDialog> {
  final _controller = TextEditingController();
  bool _onServer = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit({required bool serverSupported}) async {
    final uri = normalizeFeedUrl(_controller.text);
    if (uri == null) {
      setState(() => _error = 'Enter a valid feed address (https://…).');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(podcastRepositoryProvider)
          .add(uri, onServer: serverSupported && _onServer);
      ref.invalidate(podcastSubscriptionsProvider);
      ref.invalidate(podcastNewestProvider);
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = podcastErrorMessage(error);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final serverSupported =
        (ref.watch(podcastServerSupportedProvider).valueOrNull ?? false) &&
        (ref.watch(podcastCanManageProvider).valueOrNull ?? true);
    return AlertDialog(
      title: Text(context.tr('Add a podcast')),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              enabled: !_busy,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                labelText: context.tr('RSS feed address'),
                hintText: 'https://example.com/podcast.xml',
                errorText: _error,
                errorMaxLines: 3,
              ),
              onSubmitted: (_) =>
                  _busy ? null : _submit(serverSupported: serverSupported),
            ),
            const SizedBox(height: 16),
            if (serverSupported)
              SegmentedButton<bool>(
                segments: [
                  ButtonSegment(
                    value: true,
                    icon: const Icon(Icons.dns_outlined),
                    label: Text(context.tr('On the server')),
                  ),
                  ButtonSegment(
                    value: false,
                    icon: const Icon(Icons.smartphone_outlined),
                    label: Text(context.tr('On this device')),
                  ),
                ],
                selected: {_onServer},
                onSelectionChanged: _busy
                    ? null
                    : (value) => setState(() => _onServer = value.first),
              )
            else
              Text(
                context.tr(
                  'Your server does not manage podcasts, so this feed is '
                  'kept on this device and read directly from its source.',
                ),
                style: Theme.of(context).textTheme.bodySmall,
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
          child: Text(context.tr('Cancel')),
        ),
        FilledButton(
          onPressed: _busy
              ? null
              : () => _submit(serverSupported: serverSupported),
          child: _busy
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(context.tr('Add')),
        ),
      ],
    );
  }
}
