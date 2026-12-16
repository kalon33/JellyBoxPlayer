import 'package:jplayer/src/domain/models/models.dart';
import 'package:xml/xml.dart';

class PodcastFeedException implements Exception {
  const PodcastFeedException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// A parsed RSS 2.0 podcast feed (with the iTunes extensions podcasts use).
class ParsedPodcastFeed {
  const ParsedPodcastFeed({
    required this.title,
    required this.episodes,
    this.description,
    this.imageUrl,
  });

  final String title;
  final String? description;
  final Uri? imageUrl;
  final List<PodcastEpisode> episodes;
}

final _tags = RegExp(r'<[^>]+>');

String? _text(XmlElement? element) {
  final value = element?.innerText.trim();
  return value == null || value.isEmpty ? null : value;
}

XmlElement? _child(XmlElement parent, String local) =>
    parent.childElements.where((e) => e.name.local == local).firstOrNull;

String? _plain(String? html) {
  if (html == null) return null;
  final stripped = html
      .replaceAll(RegExp('<br\\s*/?>|</p>', caseSensitive: false), '\n')
      .replaceAll(_tags, '')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'")
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll(RegExp(r'\n{3,}'), '\n\n')
      .trim();
  return stripped.isEmpty ? null : stripped;
}

/// `HH:MM:SS`, `MM:SS` or plain seconds, as found in `itunes:duration`.
Duration parseItunesDuration(String? raw) {
  if (raw == null) return Duration.zero;
  final parts = raw.trim().split(':');
  if (parts.isEmpty || parts.length > 3) return Duration.zero;
  final numbers = [for (final part in parts) double.tryParse(part)];
  if (numbers.any((n) => n == null)) return Duration.zero;
  var seconds = 0.0;
  for (final n in numbers) {
    seconds = seconds * 60 + n!;
  }
  return Duration(milliseconds: (seconds * 1000).round());
}

const _months = {
  'jan': 1, 'feb': 2, 'mar': 3, 'apr': 4, 'may': 5, 'jun': 6,
  'jul': 7, 'aug': 8, 'sep': 9, 'oct': 10, 'nov': 11, 'dec': 12, //
};

/// RFC 822 dates (`Tue, 10 Jun 2025 04:00:00 +0200`) as used by RSS.
DateTime? parseRssDate(String? raw) {
  if (raw == null) return null;
  final iso = DateTime.tryParse(raw.trim());
  if (iso != null) return iso.toUtc();
  final match = RegExp(
    r'(\d{1,2})\s+([A-Za-z]{3})[a-z]*\s+(\d{2,4})\s+(\d{1,2}):(\d{2})'
    r'(?::(\d{2}))?\s*([+-]\d{4}|[A-Za-z]{1,4})?',
  ).firstMatch(raw);
  if (match == null) return null;
  final month = _months[match.group(2)!.toLowerCase()];
  if (month == null) return null;
  var year = int.parse(match.group(3)!);
  if (year < 100) year += year < 70 ? 2000 : 1900;
  var date = DateTime.utc(
    year,
    month,
    int.parse(match.group(1)!),
    int.parse(match.group(4)!),
    int.parse(match.group(5)!),
    int.tryParse(match.group(6) ?? '') ?? 0,
  );
  final zone = match.group(7);
  if (zone != null && RegExp(r'^[+-]\d{4}$').hasMatch(zone)) {
    final sign = zone.startsWith('-') ? -1 : 1;
    final offset = Duration(
      hours: int.parse(zone.substring(1, 3)),
      minutes: int.parse(zone.substring(3, 5)),
    );
    date = sign > 0 ? date.subtract(offset) : date.add(offset);
  }
  return date;
}

String? _containerOf(String url, String? mime) {
  switch (mime?.toLowerCase()) {
    case 'audio/mpeg' || 'audio/mp3':
      return 'mp3';
    case 'audio/mp4' || 'audio/x-m4a' || 'audio/m4a' || 'audio/aac':
      return 'm4a';
    case 'audio/ogg' || 'audio/vorbis':
      return 'ogg';
    case 'audio/opus':
      return 'opus';
    case 'audio/flac':
      return 'flac';
    case 'audio/wav' || 'audio/x-wav':
      return 'wav';
  }
  final path = Uri.tryParse(url)?.path.toLowerCase() ?? '';
  final dot = path.lastIndexOf('.');
  if (dot < 0) return null;
  final ext = path.substring(dot + 1);
  return const {'mp3', 'm4a', 'aac', 'ogg', 'opus', 'flac', 'wav'}.contains(ext)
      ? ext
      : null;
}

/// Parses [xml] (RSS 2.0). [feedUrl] identifies the channel; episodes are
/// returned newest first. Items without an audio enclosure are skipped.
ParsedPodcastFeed parsePodcastFeed(String xml, {required String feedUrl}) {
  final XmlDocument document;
  try {
    document = XmlDocument.parse(xml);
  } on XmlException catch (_) {
    throw const PodcastFeedException('The address does not return valid XML.');
  }
  final channel = document.rootElement.name.local == 'rss'
      ? _child(document.rootElement, 'channel')
      : null;
  if (channel == null) {
    throw const PodcastFeedException('This is not an RSS podcast feed.');
  }
  final title = _text(_child(channel, 'title')) ?? feedUrl;
  final channelImage =
      _child(channel, 'image')?.getAttribute('href') ??
      _text(_child(_child(channel, 'image') ?? channel, 'url'));
  final itunesImage = channel.childElements
      .where((e) => e.name.local == 'image' && e.getAttribute('href') != null)
      .firstOrNull
      ?.getAttribute('href');
  final image = Uri.tryParse(itunesImage ?? channelImage ?? '');
  final imageUrl = image != null && image.hasScheme ? image : null;
  final episodes = <PodcastEpisode>[];
  for (final item in channel.childElements.where(
    (e) => e.name.local == 'item',
  )) {
    final enclosure = _child(item, 'enclosure');
    final audio = enclosure?.getAttribute('url');
    if (audio == null || audio.isEmpty) continue;
    final type = enclosure?.getAttribute('type');
    if (type != null &&
        type.isNotEmpty &&
        !type.toLowerCase().startsWith('audio')) {
      continue;
    }
    final itemTitle = _text(_child(item, 'title')) ?? audio;
    final guid = _text(_child(item, 'guid')) ?? audio;
    final epImage = item.childElements
        .where((e) => e.name.local == 'image')
        .map((e) => e.getAttribute('href'))
        .whereType<String>()
        .firstOrNull;
    episodes.add(
      PodcastEpisode(
        id: guid,
        channelId: feedUrl,
        title: itemTitle,
        origin: PodcastOrigin.local,
        audioUrl: audio,
        description: _plain(
          _text(_child(item, 'summary')) ??
              _text(_child(item, 'encoded')) ??
              _text(_child(item, 'description')),
        ),
        publishedAt: parseRssDate(_text(_child(item, 'pubDate'))),
        duration: parseItunesDuration(_text(_child(item, 'duration'))),
        imageUrl: Uri.tryParse(epImage ?? '') ?? imageUrl,
        channelTitle: title,
        container: _containerOf(audio, type),
        codec: _containerOf(audio, type),
      ),
    );
  }
  episodes.sort(
    (a, b) => (b.publishedAt ?? DateTime.fromMillisecondsSinceEpoch(0))
        .compareTo(a.publishedAt ?? DateTime.fromMillisecondsSinceEpoch(0)),
  );
  return ParsedPodcastFeed(
    title: title,
    description: _plain(
      _text(_child(channel, 'summary')) ??
          _text(_child(channel, 'description')),
    ),
    imageUrl: imageUrl,
    episodes: episodes,
  );
}
