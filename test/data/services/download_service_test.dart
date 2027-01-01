import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/src/data/services/download_service.dart';
import 'package:jplayer/src/domain/models/models.dart';

LibraryItem songWithUrl(String path, {String? container}) => LibraryItem(
  id: 'podcast-local:c1:ep1',
  name: 'Episode',
  kind: ItemKind.song,
  path: path,
  audioSources: [
    if (container != null) AudioSourceInfo(container: container),
  ],
);

void main() {
  test('recognises enclosure addresses as direct downloads', () {
    expect(
      DownloadService.directDownloadUrl(
        songWithUrl('https://example.com/a.mp3'),
      ),
      isNotNull,
    );
    expect(
      DownloadService.directDownloadUrl(songWithUrl('/local/file.mp3')),
      isNull,
    );
    expect(
      DownloadService.directDownloadUrl(songWithUrl('ftp://example.com/a')),
      isNull,
    );
  });

  test('picks the container of a direct download', () {
    final mp3 = Uri.parse('https://example.com/audio/episode.mp3');
    expect(
      DownloadService.directContainer(songWithUrl(mp3.toString()), mp3),
      'mp3',
    );
    final ogg = Uri.parse('https://example.com/audio/episode.ogg');
    expect(
      DownloadService.directContainer(songWithUrl(ogg.toString()), ogg),
      'ogg',
    );
    final plain = Uri.parse('https://example.com/audio/episode');
    expect(
      DownloadService.directContainer(songWithUrl(plain.toString()), plain),
      'mp3',
    );
    final labelled = songWithUrl(plain.toString(), container: 'm4a');
    expect(DownloadService.directContainer(labelled, plain), 'm4a');
  });
}
