import 'package:jplayer/src/l10n/app_language.dart';

class OfflineException implements Exception {
  const OfflineException();

  @override
  String toString() => tr('No connection to the server');
}
