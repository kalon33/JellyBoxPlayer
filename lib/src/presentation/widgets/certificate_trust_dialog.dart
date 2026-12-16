import 'package:flutter/material.dart';
import 'package:jplayer/src/core/network/certificate_trust.dart';
import 'package:jplayer/src/l10n/app_language.dart';
import 'package:jplayer/src/presentation/widgets/adaptive_dialog_action.dart';

class CertificateTrustDialog extends StatelessWidget {
  const CertificateTrustDialog({required this.certificate, super.key});

  final ServerCertificate certificate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = MaterialLocalizations.of(context);

    return AlertDialog.adaptive(
      title: Text(context.tr('Untrusted certificate')),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              certificate.selfSigned
                  ? context.tr(
                      '{host} uses a self-signed certificate, so '
                      'its identity cannot be verified automatically.',
                      {'host': certificate.host},
                    )
                  : context.tr(
                      '{host} uses a certificate that cannot be '
                      'verified automatically.',
                      {'host': certificate.host},
                    ),
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            _field(context, context.tr('Issued to'), certificate.commonName),
            _field(context, context.tr('Issued by'), certificate.issuerName),
            _field(
              context,
              context.tr(certificate.expired ? 'Expired' : 'Expires'),
              localizations.formatShortDate(certificate.validTo.toLocal()),
              valueColor: certificate.expired ? theme.colorScheme.error : null,
            ),
            _field(
              context,
              'SHA-256',
              certificate.readableFingerprint,
              monospace: true,
            ),
            const SizedBox(height: 12),
            Text(
              context.tr(
                'JellyBox will trust {host} from now on, even if '
                'its certificate changes. Only continue if this is your server.',
                {'host': certificate.host},
              ),
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
      actions: [
        AdaptiveDialogAction(
          onPressed: () => Navigator.of(context).pop(false),
          isDefaultAction: true,
          child: Text(context.tr('Cancel')),
        ),
        AdaptiveDialogAction(
          onPressed: () => Navigator.of(context).pop(true),
          isDestructiveAction: true,
          child: Text(context.tr('Trust')),
        ),
      ],
    );
  }

  Widget _field(
    BuildContext context,
    String label,
    String value, {
    bool monospace = false,
    Color? valueColor,
  }) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.textTheme.bodySmall?.color,
            ),
          ),
          SelectableText(
            value,
            style:
                (monospace
                        ? theme.textTheme.bodySmall?.copyWith(
                            fontFamily: 'Courier',
                          )
                        : theme.textTheme.bodyMedium)
                    ?.copyWith(color: valueColor),
          ),
        ],
      ),
    );
  }
}
