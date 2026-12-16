import 'package:jplayer/src/l10n/app_language.dart';
import 'package:intl/intl.dart';

String formatPodcastDuration(Duration duration) {
  if (duration <= Duration.zero) return '';
  final hours = duration.inHours;
  final minutes = duration.inMinutes.remainder(60);
  if (hours == 0) return tr('{m} min', {'m': duration.inMinutes.clamp(1, 59)});
  return minutes == 0
      ? tr('{h} h', {'h': hours})
      : tr('{h} h {m} min', {'h': hours, 'm': minutes});
}

String formatPodcastDate(DateTime? date) =>
    date == null ? '' : DateFormat.yMMMd().format(date.toLocal());

String formatPodcastClock(Duration duration) {
  final hours = duration.inHours;
  final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  return hours > 0
      ? '$hours:$minutes:$seconds'
      : '${duration.inMinutes}:$seconds';
}
