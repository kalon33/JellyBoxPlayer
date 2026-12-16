import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/src/data/backend/subsonic/subsonic_credentials.dart';
import 'package:jplayer/src/data/api/subsonic/subsonic_api.dart';
import 'package:jplayer/src/data/backend/subsonic/mappers/subsonic_podcast_mapper.dart';
import 'package:jplayer/src/data/backend/subsonic/subsonic_podcasts.dart';
import 'package:jplayer/src/domain/models/models.dart';

Uri? _image(String id) => Uri.parse('https://srv/rest/getCoverArt?id=$id');

void main() {
  final section = <String, dynamic>{
    'channel': [
      {
        'id': 'pc-1',
        'url': 'https://feed.example/rss',
        'title': 'Show',
        'description': '<p>About &amp; more</p>',
        'coverArt': 'pc-1',
        'status': 'completed',
        'episode': [
          {
            'id': 'e-old',
            'streamId': 'm-old',
            'title': 'Old',
            'publishDate': '2025-01-01T10:00:00.000Z',
            'status': 'completed',
            'duration': 600,
            'suffix': 'mp3',
          },
          {
            'id': 'e-new',
            'title': 'New',
            'publishDate': '2025-02-01T10:00:00.000Z',
            'status': 'new',
          },
        ],
      },
    ],
  };

  test('maps channels and orders episodes newest first', () {
    final channel = subsonicPodcastChannels(section, image: _image).single;
    expect(channel.id, 'pc-1');
    expect(channel.description, 'About & more');
    expect(channel.imageUrl.toString(), contains('id=pc-1'));
    expect(channel.episodes.map((e) => e.id), ['e-new', 'e-old']);
    expect(channel.episodes.every((e) => e.channelId == 'pc-1'), isTrue);
  });

  test('server episodes stream through their own id, downloaded or not', () {
    final episodes = subsonicPodcastChannels(
      section,
      image: _image,
    ).single.episodes;
    expect(episodes.first.status, PodcastEpisodeStatus.newEpisode);
    expect(episodes.first.isPlayable, isTrue);
    expect(episodes.first.toLibraryItem().id, 'e-new');
    expect(
      episodes.first.copyWith(status: PodcastEpisodeStatus.error).isPlayable,
      isFalse,
    );
    final ready = episodes.last;
    expect(ready.isPlayable, isTrue);
    final item = ready.toLibraryItem();
    expect(item.id, 'm-old', reason: 'plays through stream?id=<streamId>');
    expect(item.isRadioStream, isFalse);
    expect(item.audioSources.single.codec, 'mp3');
    expect(item.podcastEpisodeId, 'e-old');
  });

  test('covers: pc- ids go through getCoverArt, absolute URLs are kept', () {
    final channel = subsonicPodcastChannels({
      'channel': [
        {'id': 'a', 'title': 'A', 'coverArt': 'pc-a'},
        {'id': 'b', 'title': 'B', 'coverArt': 'https://cdn.example/b.jpg'},
        {
          'id': 'c',
          'title': 'C',
          'originalImageUrl': 'https://cdn.example/c.jpg',
        },
      ],
    }, image: _image);
    expect(channel[0].imageUrl.toString(), contains('id=pc-a'));
    expect(channel[1].imageUrl.toString(), 'https://cdn.example/b.jpg');
    expect(channel[2].imageUrl.toString(), 'https://cdn.example/c.jpg');
  });

  test('tolerates a single channel object instead of a list', () {
    final one = subsonicPodcastChannels({
      'channel': {'id': 'x', 'title': 'Solo'},
    }, image: _image);
    expect(one.single.title, 'Solo');
    expect(subsonicPodcastChannels(const {}, image: _image), isEmpty);
  });

  test('reads bookmarks by media id', () {
    final bookmarks = subsonicBookmarks({
      'bookmark': [
        {
          'position': 125000,
          'changed': '2025-03-01T00:00:00Z',
          'entry': {'id': 'm-old'},
        },
        {'position': 1, 'entry': <String, dynamic>{}},
      ],
    });
    expect(bookmarks.keys, ['m-old']);
    expect(bookmarks['m-old']!.position, const Duration(seconds: 125));
  });

  group('SubsonicPodcasts.isUnsupported', () {
    DioException failure(int status, [String? message]) => DioException(
      requestOptions: RequestOptions(),
      response: Response<dynamic>(
        requestOptions: RequestOptions(),
        statusCode: status,
        statusMessage: message,
      ),
    );

    test('Navidrome answers 501', () {
      expect(SubsonicPodcasts.isUnsupported(failure(501)), isTrue);
    });
    test('a generic 500 is not "unsupported"', () {
      expect(SubsonicPodcasts.isUnsupported(failure(500)), isFalse);
      expect(
        SubsonicPodcasts.isUnsupported(failure(500, 'Not implemented')),
        isTrue,
      );
    });
    test('Navidrome without a podcast plugin', () {
      expect(
        SubsonicPodcasts.isUnsupported(
          failure(
            500,
            'Podcast support requires a podcast plugin to be configured',
          ),
        ),
        isTrue,
      );
    });
    test('network failures are not "unsupported"', () {
      expect(
        SubsonicPodcasts.isUnsupported(
          DioException(requestOptions: RequestOptions()),
        ),
        isFalse,
      );
    });
  });

  group('SubsonicPodcasts.canManage', () {
    SubsonicPodcasts serverWith(Object? Function() answer) {
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              try {
                handler.resolve(
                  Response<Object?>(requestOptions: options, data: answer()),
                );
              } on DioException catch (error) {
                handler.reject(error);
              }
            },
          ),
        );
      return SubsonicPodcasts(
        SubsonicApi(
          dio,
          baseUrl: 'https://navidrome',
          credentials: const SubsonicCredentials.plain(
            username: 'ana',
            password: 'x',
          ),
        ),
      );
    }

    Map<String, Object?> user(Map<String, Object?> roles) => {
      'subsonic-response': {
        'status': 'ok',
        'user': {'username': 'ana', ...roles},
      },
    };

    test('administrators can', () async {
      expect(
        await serverWith(() => user({'adminRole': true})).canManage(),
        isTrue,
      );
    });
    test('so can accounts with the podcast role', () async {
      expect(
        await serverWith(
          () => user({'adminRole': false, 'podcastRole': true}),
        ).canManage(),
        isTrue,
      );
    });
    test('other accounts cannot', () async {
      expect(
        await serverWith(
          () => user({'adminRole': false, 'podcastRole': false}),
        ).canManage(),
        isFalse,
      );
    });
    test('unreadable roles leave the decision to the server', () async {
      final server = serverWith(
        () => throw DioException(requestOptions: RequestOptions()),
      );
      expect(await server.canManage(), isTrue);
    });
  });
}
