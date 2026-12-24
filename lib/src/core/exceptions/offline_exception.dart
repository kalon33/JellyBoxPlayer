import 'package:jplayer/src/l10n/intl_message.dart';

class OfflineException implements Exception {
  const OfflineException();

  @override
  String toString() => tr('No connection to the server');
}
