import 'package:jplayer/src/core/enums/network_exceptions.dart';
import 'package:jplayer/src/l10n/intl_message.dart';

class NetworkException implements Exception {
  NetworkException.badResponse({this.statusCode, this.message})
    : type = (statusCode != null)
          ? NetworkExceptionType.badResponse
          : NetworkExceptionType.other;

  NetworkException.cancel()
    : type = NetworkExceptionType.cancel,
      statusCode = null,
      message = null;

  NetworkException.connection()
    : type = NetworkExceptionType.connection,
      statusCode = null,
      message = null;

  NetworkException.timeout()
    : type = NetworkExceptionType.timeout,
      statusCode = null,
      message = null;

  NetworkException.unknown()
    : type = NetworkExceptionType.other,
      statusCode = null,
      message = null;

  final NetworkExceptionType type;
  final int? statusCode;
  final String? message;

  @override
  String toString() {
    if (message != null) return message!;

    switch (type) {
      case NetworkExceptionType.badResponse:
        return tr('Bad response status: {code}', {'code': statusCode});

      case NetworkExceptionType.cancel:
        return tr('Network request canceled');

      case NetworkExceptionType.connection:
        return tr('Network connection error');

      case NetworkExceptionType.timeout:
        return tr('Network connection timeout');

      case NetworkExceptionType.other:
        return tr('Unknown network error');
    }
  }
}
