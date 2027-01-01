import 'package:jplayer/src/data/backend/subsonic/mappers/subsonic_item_mapper.dart';
import 'package:jplayer/src/domain/models/models.dart';

typedef PodcastImageResolver = Uri? Function(String coverArtId);

List<Map<String, dynamic>> _maps(Object? value) {
  if (value is Map) return [Map<String, dynamic>.from(value)];
  if (value is List) {
    return [
      for (final item in value)
        if (item is Map) Map<String, dynamic>.from(item),
    ];
  }
  return const [];
}

String? _string(Object? value) {
  final text = value?.toString().trim();
  return text == null || text.isEmpty ? null : text;
}

Uri? _imageOf(Map<String, dynamic> json, PodcastImageResolver resolve) {
  final art = _string(json['coverArt']);
  if (art != null) {
    // Navidrome may hand back the publisher's absolute image URL.
    final absolute = Uri.tryParse(art);
    if (absolute != null &&
        (absolute.isScheme('http') || absolute.isScheme('https'))) {
      return absolute;
    }
    return resolve(art);
  }
  final original = Uri.tryParse(_string(json['originalImageUrl']) ?? '');
  return original != null && original.hasScheme ? original : null;
}

PodcastEpisode subsonicPodcastEpisode(
  Map<String, dynamic> json, {
  required PodcastImageResolver image,
  String? channelTitle,
  Uri? channelImage,
}) {
  final id = _string(json['id']) ?? '';
  final suffix = _string(json['suffix']);
  final seconds = json['duration'];
  final positionMs = json['positionMs'];
  return PodcastEpisode(
    id: id,
    channelId: _string(json['channelId']) ?? '',
    title: _string(json['title']) ?? 'Untitled episode',
    origin: PodcastOrigin.server,
    streamId: _string(json['streamId']),
    description: subsonicPlainText(_string(json['description'])),
    publishedAt: DateTime.tryParse(_string(json['publishDate']) ?? '')?.toUtc(),
    duration: Duration(seconds: seconds is num ? seconds.round() : 0),
    status: PodcastEpisodeStatus.parse(_string(json['status'])),
    // Navidrome extension: the account's listen state, so lu/non-lu follows
    // the user across devices.
    position: positionMs is num && positionMs > 0
        ? Duration(milliseconds: positionMs.round())
        : null,
    played: json['played'] == true,
    imageUrl: _imageOf(json, image) ?? channelImage,
    channelTitle: channelTitle,
    container: suffix,
    codec: subsonicCodecForSuffix(suffix),
    errorMessage: _string(json['errorMessage']),
  );
}

PodcastChannel subsonicPodcastChannel(
  Map<String, dynamic> json, {
  required PodcastImageResolver image,
}) {
  final title = _string(json['title']) ?? _string(json['url']) ?? 'Podcast';
  final cover = _imageOf(json, image);
  final id = _string(json['id']) ?? '';
  final episodes = [
    for (final episode in _maps(json['episode']))
      subsonicPodcastEpisode(
        {'channelId': id, ...episode},
        image: image,
        channelTitle: title,
        channelImage: cover,
      ),
  ]..sort(_newestFirst);
  return PodcastChannel(
    id: id,
    title: title,
    origin: PodcastOrigin.server,
    url: _string(json['url']),
    description: subsonicPlainText(_string(json['description'])),
    imageUrl: cover,
    episodes: episodes,
    status: PodcastEpisodeStatus.parse(_string(json['status'])),
    errorMessage: _string(json['errorMessage']),
  );
}

int _newestFirst(PodcastEpisode a, PodcastEpisode b) =>
    (b.publishedAt ?? DateTime.fromMillisecondsSinceEpoch(0)).compareTo(
      a.publishedAt ?? DateTime.fromMillisecondsSinceEpoch(0),
    );

List<PodcastChannel> subsonicPodcastChannels(
  Map<String, dynamic> section, {
  required PodcastImageResolver image,
}) => [
  for (final channel in _maps(section['channel']))
    subsonicPodcastChannel(channel, image: image),
];

List<PodcastEpisode> subsonicNewestEpisodes(
  Map<String, dynamic> section, {
  required PodcastImageResolver image,
}) => [
  for (final episode in _maps(section['episode']))
    subsonicPodcastEpisode(episode, image: image),
];

/// `getBookmarks` entries keyed by media id: `(position, changed)`.
Map<String, ({Duration position, DateTime? changed})> subsonicBookmarks(
  Map<String, dynamic> section,
) {
  final result = <String, ({Duration position, DateTime? changed})>{};
  for (final bookmark in _maps(section['bookmark'])) {
    final entry = bookmark['entry'];
    final id = entry is Map ? _string(entry['id']) : null;
    final position = bookmark['position'];
    if (id == null || position is! num) continue;
    result[id] = (
      position: Duration(milliseconds: position.round()),
      changed: DateTime.tryParse(_string(bookmark['changed']) ?? '')?.toUtc(),
    );
  }
  return result;
}
