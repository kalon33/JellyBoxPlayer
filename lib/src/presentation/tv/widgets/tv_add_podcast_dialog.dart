import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';
import 'package:jplayer/src/l10n/intl_message.dart';
import 'package:jplayer/src/presentation/pages/podcasts/podcast_actions.dart';
import 'package:jplayer/src/presentation/tv/tv_tokens.dart';
import 'package:jplayer/src/presentation/tv/widgets/tv_button.dart';
import 'package:jplayer/src/presentation/tv/widgets/tv_text_field.dart';
import 'package:jplayer/src/data/podcasts/podcast_repository.dart';

/// Subscribes to an RSS feed from the TV: the address is typed with the
/// remote's keyboard, on the server when it supports podcasts, else here.
class TvAddPodcastDialog extends ConsumerStatefulWidget {
  const TvAddPodcastDialog({super.key});

  static Future<void> show(BuildContext context) => showDialog<void>(
    context: context,
    builder: (context) => const TvAddPodcastDialog(),
  );

  @override
  ConsumerState<TvAddPodcastDialog> createState() => _TvAddPodcastDialogState();
}

class _TvAddPodcastDialogState extends ConsumerState<TvAddPodcastDialog> {
  final _url = TextEditingController();
  bool _onServer = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _url.dispose();
    super.dispose();
  }

  Future<void> _submit(bool serverSupported) async {
    final uri = normalizeFeedUrl(_url.text);
    if (uri == null) {
      setState(() => _error = context.tr('Enter a valid feed address.'));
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
      ref
        ..invalidate(podcastSubscriptionsProvider)
        ..invalidate(podcastNewestProvider);
      if (mounted) Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = podcastErrorMessage(error);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final serverSupported =
        (ref.watch(podcastServerSupportedProvider).valueOrNull ?? false) &&
        (ref.watch(podcastCanManageProvider).valueOrNull ?? true);
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('Add podcast'),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              TvTextField(
                label: context.tr('RSS feed address'),
                controller: _url,
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.done,
                autofocus: true,
                onSubmitted: (_) => _submit(serverSupported),
              ),
              if (serverSupported) ...[
                const SizedBox(height: 14),
                TvButton(
                  label: _onServer
                      ? context.tr('Save on the server')
                      : context.tr('Save on this device'),
                  icon: _onServer ? Icons.dns_outlined : Icons.tv,
                  onSelect: () => setState(() => _onServer = !_onServer),
                ),
              ],
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: const TextStyle(color: Colors.redAccent)),
              ],
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TvButton(
                    label: context.tr('Cancel'),
                    onSelect: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 10),
                  TvButton(
                    label: context.tr('Add'),
                    icon: Icons.add,
                    primary: true,
                    busy: _busy,
                    onSelect: () => _submit(serverSupported),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                context.tr('The address is checked before it is saved.'),
                style: TvTokens.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
