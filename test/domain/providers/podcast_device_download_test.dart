import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';

PodcastEpisode episode({
  PodcastOrigin origin = PodcastOrigin.server,
  String? streamId,
  String? audioUrl,
}) => PodcastEpisode(
      id: origin == PodcastOrigin.server ? 'ep-1' : 'guid-1',
      channelId: 'c1',
      title: 'Episode',
      origin: origin,
      streamId: streamId,
      audioUrl: audioUrl,
    );

void main() {
  test('server episodes download under their stream id', () {
    expect(podcastEpisodeDeviceId(episode(streamId: 'm-1')), 'm-1');
    expect(podcastEpisodeDeviceId(episode(streamId: null)), 'ep-1');
  });

  test('local feed episodes download under their podcast-local id', () {
    final local = episode(origin: PodcastOrigin.local, audioUrl: 'https://a');
    expect(
      podcastEpisodeDeviceId(local),
      'podcast-local:c1:guid-1',
    );
    expect(podcastEpisodeDownloadable(local), isTrue);
    expect(
      podcastEpisodeDownloadable(
        episode(origin: PodcastOrigin.local, audioUrl: null),
      ),
      isFalse,
    );
  });

  test('server episodes need a stream id to be downloadable', () {
    expect(podcastEpisodeDownloadable(episode(streamId: 'm-1')), isTrue);
    expect(podcastEpisodeDownloadable(episode(streamId: null)), isFalse);
  });
}
