// Renders the podcast and statistics screens with synthetic data.
//
// Always runs as a widget test (the pages must build and show the right
// content). Set UPDATE_DOC_SCREENSHOTS=1 to also write the PNGs used by
// docs/podcasts.md and docs/statistics.md into docs/screenshots/:
//
//   UPDATE_DOC_SCREENSHOTS=1 flutter test test/screenshots
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:jplayer/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:jplayer/src/data/api/subsonic/subsonic_api.dart';
import 'package:jplayer/src/data/backend/stream_source.dart';
import 'package:jplayer/src/data/backend/subsonic/subsonic_podcasts.dart';
import 'package:jplayer/src/data/podcasts/podcast_repository.dart';
import 'package:jplayer/src/data/services/image_service.dart';
import 'package:jplayer/src/data/storages/download_database.dart';
import 'package:jplayer/src/data/storages/podcast_database.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/domain/providers/listening_stats_provider.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';
import 'package:jplayer/src/domain/providers/podcast_stats_provider.dart';
import 'package:jplayer/src/domain/stats/podcast_stats.dart';
import 'package:jplayer/src/l10n/intl_message.dart';
import 'package:jplayer/src/presentation/pages/stats/podcast_stats_page.dart';
import 'package:jplayer/src/presentation/themes/themes.dart';
import 'package:jplayer/src/presentation/tv/pages/tv_podcast_channel_page.dart';
import 'package:jplayer/src/presentation/tv/pages/tv_podcast_stats_page.dart';
import 'package:jplayer/src/presentation/tv/pages/tv_podcasts_page.dart';
import 'package:jplayer/src/presentation/tv/tv_tokens.dart';
import 'package:jplayer/src/core/enums/enums.dart';
import 'package:jplayer/src/domain/stats/listening_stats.dart';
import 'package:jplayer/src/presentation/pages/podcasts/podcast_actions.dart';
import 'package:jplayer/src/presentation/pages/podcasts/podcast_channel_page.dart';
import 'package:jplayer/src/presentation/pages/podcasts/podcasts_page.dart';
import 'package:jplayer/src/presentation/pages/stats/stats_page.dart';
import 'package:jplayer/src/presentation/widgets/podcast/podcast_cover.dart';
import 'package:jplayer/src/providers/image_service_provider.dart';

import '../app_wrapper.dart';
import '../provider_container.dart';

final _write = Platform.environment['UPDATE_DOC_SCREENSHOTS'] == '1';

Future<void> _loadFonts() async {
  final loader = FontLoader('Gilroy');
  for (final weight in const [
    'Regular',
    'Medium',
    'Semibold',
    'Bold',
    'Extrabold',
  ]) {
    final file = File('assets/fonts/Gilroy/Gilroy-$weight.ttf');
    loader.addFont(Future.value(ByteData.sublistView(file.readAsBytesSync())));
  }
  await loader.load();

  // Material icon glyphs, from the Flutter SDK running the test.
  final root = Platform.environment['FLUTTER_ROOT'];
  final icons = root == null
      ? null
      : File(
          '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
        );
  if (icons != null && icons.existsSync()) {
    final iconLoader = FontLoader('MaterialIcons')
      ..addFont(Future.value(ByteData.sublistView(icons.readAsBytesSync())));
    await iconLoader.load();
  }
}

/// A flat gradient tile standing in for cover art.
Future<ImageProvider> _cover(int seed) async {
  const size = 256.0;
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final hue = (seed * 67) % 360;
  final paint = Paint()
    ..shader = ui.Gradient.linear(Offset.zero, const Offset(size, size), [
      HSLColor.fromAHSL(1, hue.toDouble(), 0.6, 0.45).toColor(),
      HSLColor.fromAHSL(1, ((hue + 50) % 360).toDouble(), 0.7, 0.25).toColor(),
    ]);
  canvas.drawRect(const Rect.fromLTWH(0, 0, size, size), paint);
  canvas.drawCircle(
    const Offset(size * 0.7, size * 0.3),
    size * 0.18,
    Paint()..color = Colors.white.withValues(alpha: 0.25),
  );
  final image = await recorder.endRecording().toImage(256, 256);
  final bytes = (await image.toByteData(format: ui.ImageByteFormat.png))!;
  return MemoryImage(bytes.buffer.asUint8List());
}

class _FakeImages extends ImageService {
  _FakeImages(this._covers) : super(client: () => throw UnimplementedError());

  final List<ImageProvider> _covers;

  @override
  ImageProvider itemImage(
    LibraryItem item, {
    ImageKind kind = ImageKind.primary,
    int? size,
    String fallback = '',
  }) => _covers[item.id.hashCode.abs() % _covers.length];
}

class _SeededProgress extends PodcastProgressNotifier {
  _SeededProgress(super.repository, Map<String, PodcastProgress> seed) {
    state = seed;
  }

  @override
  Future<void> reload() async {}
}

Future<void> _shot(
  WidgetTester tester,
  String name, {
  Size size = const Size(430, 932),
}) async {
  if (!_write) return;
  await tester.runAsync(() async {
    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byKey(const ValueKey('shot')),
    );
    final image = await boundary.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('docs/screenshots/$name.png');
    file.parent.createSync(recursive: true);
    file.writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

Widget _framed(
  ProviderContainer container,
  Widget page, {
  Locale locale = const Locale('en'),
}) =>
    createTestApp(
      providerContainer: container,
      locale: locale,
      home: RepaintBoundary(key: const ValueKey('shot'), child: page),
    );

PodcastRepository _repository({required bool withServerApi}) =>
    PodcastRepository(
      database: PodcastDatabase(DownloadDatabase(), userId: 'u'),
      fetcher: PodcastFeedFetcher(),
      server: withServerApi
          ? SubsonicPodcasts(SubsonicApi(Dio(), baseUrl: 'https://navidrome'))
          : null,
    );

/// The shared page chrome reads a few plugins (preferences, cache folders,
/// connectivity). Answer them with inert values.
void _stubPlatform() {
  SharedPreferences.setMockInitialValues({});
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  for (final channel in const [
    'plugins.flutter.io/path_provider',
    'dev.fluttercommunity.plus/connectivity',
    'dev.fluttercommunity.plus/connectivity_status',
  ]) {
    messenger.setMockMethodCallHandler(MethodChannel(channel), (call) async {
      return switch (call.method) {
        'check' => <String>['wifi'],
        'listen' || 'cancel' => null,
        _ => Directory.systemTemp.path,
      };
    });
  }
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    _stubPlatform();
    await initializeDateFormatting();
    await _loadFonts();
  });
  tearDown(() => debugPodcastImageProvider = null);

  final now = DateTime.now();
  final covers = <ImageProvider>[];

  setUpAll(() async {
    for (var i = 0; i < 8; i++) {
      covers.add(await _cover(i));
    }
  });

  PodcastEpisode ep(
    String id,
    String channel,
    String title,
    int daysAgo,
    int minutes, {
    String? description,
    PodcastOrigin origin = PodcastOrigin.local,
    PodcastEpisodeStatus status = PodcastEpisodeStatus.completed,
    String channelTitle = 'La Science, CQFD',
  }) => PodcastEpisode(
    id: id,
    channelId: channel,
    title: title,
    origin: origin,
    audioUrl: 'https://cdn.example/$id.mp3',
    streamId: origin == PodcastOrigin.server ? 'm-$id' : null,
    description: description,
    publishedAt: now.subtract(Duration(days: daysAgo)),
    duration: Duration(minutes: minutes),
    channelTitle: channelTitle,
    status: status,
    imageUrl: Uri.parse('https://img.example/${channel.hashCode.abs() % 8}'),
  );

  final scienceEpisodes = [
    ep(
      's1',
      'feed-science',
      'Pourquoi les chats ronronnent-ils ?',
      2,
      48,
      description:
          'Une enquête sur le mécanisme du ronronnement et ses '
          'effets sur la santé des humains comme des félins.',
    ),
    ep(
      's2',
      'feed-science',
      'Les océans, nouvelle frontière',
      9,
      52,
      description: 'Cartographier les abysses : où en est-on vraiment ?',
    ),
    ep(
      's3',
      'feed-science',
      'Mathématiques et musique',
      16,
      41,
      description:
          'De Pythagore à la synthèse sonore, les nombres '
          'derrière les notes.',
    ),
    ep(
      's4',
      'feed-science',
      'Le sommeil des oiseaux migrateurs',
      23,
      39,
      description: 'Comment dormir en volant 10 000 kilomètres.',
    ),
  ];
  final localChannels = [
    PodcastChannel(
      id: 'feed-science',
      title: 'La Science, CQFD',
      origin: PodcastOrigin.local,
      url: 'https://feeds.example/science.xml',
      description:
          'Le rendez-vous hebdomadaire pour comprendre le monde '
          'qui nous entoure, avec des chercheurs et des chercheuses.',
      imageUrl: Uri.parse('https://img.example/1'),
      episodes: scienceEpisodes,
    ),
    PodcastChannel(
      id: 'feed-jazz',
      title: 'Jazz Sessions',
      origin: PodcastOrigin.local,
      imageUrl: Uri.parse('https://img.example/2'),
    ),
    PodcastChannel(
      id: 'feed-history',
      title: 'Histoires de Sons',
      origin: PodcastOrigin.local,
      imageUrl: Uri.parse('https://img.example/3'),
    ),
    PodcastChannel(
      id: 'feed-tech',
      title: 'Code & Café',
      origin: PodcastOrigin.local,
      imageUrl: Uri.parse('https://img.example/4'),
    ),
  ];

  Map<String, PodcastProgress> progress() => {
    's1': PodcastProgress(
      episodeId: 's1',
      channelId: 'feed-science',
      position: const Duration(minutes: 19, seconds: 40),
      duration: const Duration(minutes: 48),
      updatedAt: now,
    ),
    's3': PodcastProgress(
      episodeId: 's3',
      channelId: 'feed-science',
      position: Duration.zero,
      duration: const Duration(minutes: 41),
      played: true,
      updatedAt: now,
    ),
  };

  ProviderContainer container({
    required bool serverSupported,
    bool withServerApi = true,
    bool canManage = true,
    List<PodcastChannel>? channels,
    Map<String, PodcastProgress>? seed,
    String? playing,
  }) {
    debugPodcastImageProvider = (url) =>
        covers[int.parse(url.pathSegments.last) % covers.length];
    final repository = _repository(withServerApi: withServerApi);
    return createProviderContainer(
      overrides: [
        podcastRepositoryProvider.overrideWithValue(repository),
        podcastServerSupportedProvider.overrideWith((ref) => serverSupported),
        podcastCanManageProvider.overrideWith((ref) => canManage),
        podcastSubscriptionsProvider.overrideWith(
          (ref) async => channels ?? localChannels,
        ),
        podcastNewestProvider.overrideWith(
          (ref) async => scienceEpisodes.take(3).toList(),
        ),
        podcastChannelProvider.overrideWith(
          (ref, key) async =>
              (channels ?? localChannels).firstWhere((c) => c.id == key.id),
        ),
        podcastProgressProvider.overrideWith(
          (ref) => _SeededProgress(repository, seed ?? progress()),
        ),
        currentPodcastEpisodeIdProvider.overrideWithValue(playing),
      ],
    );
  }

  Future<void> pump(
    WidgetTester tester,
    ProviderContainer container,
    Widget page, {
    Size size = const Size(430, 932),
    Locale locale = const Locale('en'),
  }) async {
    tester.view
      ..physicalSize = size * 2
      ..devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_framed(container, page, locale: locale));
    await tester.runAsync(() async {
      final context = tester.element(find.byType(MaterialApp));
      for (final cover in covers) {
        await precacheImage(cover, context);
      }
    });
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
  }

  testWidgets('podcasts tab on a server without podcast support', (
    tester,
  ) async {
    final c = container(serverSupported: false, playing: 's1');
    await pump(tester, c, const PodcastsPage());

    expect(find.text('Podcasts'), findsOneWidget);
    expect(find.textContaining('no podcast provider'), findsOneWidget);
    expect(find.text('Latest episodes'), findsOneWidget);
    expect(find.text('Subscriptions'), findsOneWidget);
    expect(find.text('Jazz Sessions'), findsOneWidget);
    await _shot(tester, 'podcasts-home');
  });

  testWidgets('podcasts tab when empty', (tester) async {
    final c = container(
      serverSupported: false,
      withServerApi: false,
      channels: const [],
    );
    await pump(tester, c, const PodcastsPage());
    expect(find.text('No podcasts yet'), findsOneWidget);
    await _shot(tester, 'podcasts-empty');
  });

  testWidgets('add-podcast dialog offers the server only when it can', (
    tester,
  ) async {
    final c = container(serverSupported: true);
    await pump(tester, c, const PodcastsPage());
    await tester.tap(find.byTooltip('Add podcast'));
    await tester.pumpAndSettle();
    expect(find.text('Add a podcast'), findsOneWidget);
    expect(find.text('On the server'), findsOneWidget);
    expect(find.text('On this device'), findsOneWidget);
    await tester.enterText(
      find.byType(TextField),
      'https://feeds.example/science.xml',
    );
    await tester.pump();
    await _shot(tester, 'podcasts-add');

    // Rejects garbage without calling anything.
    await tester.enterText(find.byType(TextField), 'nope');
    await tester.tap(find.text('Add'));
    await tester.pump();
    expect(find.textContaining('valid feed address'), findsOneWidget);
  });

  testWidgets('episode list shows resume progress and played state', (
    tester,
  ) async {
    final c = container(serverSupported: false, playing: 's1');
    await pump(
      tester,
      c,
      PodcastChannelPage(channel: localChannels.first),
      locale: const Locale('fr'),
    );

    expect(find.text('Pourquoi les chats ronronnent-ils ?'), findsOneWidget);
    expect(
      find.text('4 episodes · 3 unplayed · On this device'),
      findsOneWidget,
    );
    expect(find.textContaining('left'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    await _shot(tester, 'podcasts-episodes');
  });

  testWidgets('Navidrome episodes stream without a download', (tester) async {
    final serverChannel = PodcastChannel(
      id: 'pc-1',
      title: 'Radio Archive',
      origin: PodcastOrigin.server,
      imageUrl: Uri.parse('https://img.example/5'),
      episodes: [
        ep(
          'ep-1',
          'pc-1',
          'Streams from the publisher',
          1,
          30,
          origin: PodcastOrigin.server,
          status: PodcastEpisodeStatus.newEpisode,
          channelTitle: 'Radio Archive',
        ),
        ep(
          'ep-2',
          'pc-1',
          'Failed to download',
          3,
          31,
          origin: PodcastOrigin.server,
          status: PodcastEpisodeStatus.error,
          channelTitle: 'Radio Archive',
        ),
      ],
    );
    final c = container(
      serverSupported: true,
      channels: [serverChannel],
      seed: const {},
    );
    await pump(tester, c, PodcastChannelPage(channel: serverChannel));
    expect(find.text('Download failed on server'), findsOneWidget);
    expect(find.byTooltip('Play'), findsOneWidget);
  });

  testWidgets('statistics page', (tester) async {
    final random = math.Random(7);
    final songs = <String, LibraryItem>{};
    final artists = [
      'Radiohead', 'Daft Punk', 'Nina Simone', 'Khruangbin', 'Bonobo',
      'Tame Impala', 'Miles Davis', 'Floating Points', //
    ];
    final genres = ['Rock', 'Electronic', 'Jazz', 'Soul', 'Pop'];
    for (var i = 0; i < 40; i++) {
      final artist = artists[i % artists.length];
      songs['t$i'] = LibraryItem(
        id: 't$i',
        name: 'Track ${i + 1}',
        kind: ItemKind.song,
        duration: Duration(seconds: 150 + random.nextInt(200)),
        albumId: 'al${i ~/ 5}',
        albumName: 'Album ${i ~/ 5 + 1}',
        albumArtist: artist,
        artists: [ArtistRef(id: 'ar-$artist', name: artist)],
        genres: [genres[(i * 3) % genres.length]],
      );
    }
    final plays = <PlayRecord>[];
    for (var d = 0; d < 300; d++) {
      if (random.nextDouble() < 0.18 && d > 8) continue;
      final day = DateTime(now.year, now.month, now.day - d);
      final count = 1 + random.nextInt(d < 30 ? 14 : 8);
      for (var k = 0; k < count; k++) {
        final hour = random.nextDouble() < 0.6
            ? 17 + random.nextInt(6)
            : 7 + random.nextInt(10);
        final skewed = (math.pow(random.nextDouble(), 2.2) * 40).floor();
        plays.add((
          songId: 't$skewed',
          playedAt: day.add(Duration(hours: hour, minutes: random.nextInt(60))),
        ));
      }
    }
    final stats = computeListeningStats(
      plays: plays.where((p) => p.playedAt.isBefore(now)).toList(),
      songs: songs,
      period: StatsPeriod.month,
      now: now,
    );
    final c = createProviderContainer(
      overrides: [
        listeningStatsProvider.overrideWith((ref, period) async => stats),
        imageServiceProvider.overrideWithValue(_FakeImages(covers)),
      ],
    );
    await pump(tester, c, const StatsPage(), size: const Size(430, 4500));

    expect(find.text('Statistics'), findsOneWidget);
    expect(find.text('Daily activity'), findsOneWidget);
    expect(find.text('Most played songs'), findsOneWidget);
    expect(find.text('Genres'), findsOneWidget);
    expect(find.text('Listening history'), findsOneWidget);
    expect(stats.totalPlays, greaterThan(50));
    await _shot(tester, 'statistics');
  });

  PodcastStats podcastStats(StatsPeriod period) {
    final random = math.Random(11);
    final shows = {
      'feed-science': 'La Science, CQFD',
      'feed-jazz': 'Jazz Sessions',
      'feed-history': 'Histoires de Sons',
      'feed-tech': 'Code & Café',
    };
    final keys = shows.keys.toList();
    final listens = <PodcastListen>[];
    final done = <String, PodcastProgress>{};
    for (var d = 0; d < 330; d++) {
      if (random.nextDouble() < 0.3 && d > 3) continue;
      final day = DateTime(now.year, now.month, now.day - d);
      for (var k = 0; k < 1 + random.nextInt(3); k++) {
        final channel =
            keys[math.min(
              keys.length - 1,
              (math.pow(random.nextDouble(), 1.8) * keys.length).floor(),
            )];
        final episode = '$channel-${d ~/ 4}';
        final hour = random.nextDouble() < 0.6
            ? 7 + random.nextInt(3)
            : 17 + random.nextInt(5);
        final at = day.add(Duration(hours: hour, minutes: random.nextInt(60)));
        if (at.isAfter(now)) continue;
        listens.add(
          PodcastListen(
            episodeId: episode,
            channelId: channel,
            episodeTitle: 'Épisode ${d ~/ 4 + 1}',
            channelTitle: shows[channel]!,
            at: at.toUtc(),
            listened: Duration(minutes: 8 + random.nextInt(40)),
          ),
        );
        if (random.nextDouble() < 0.55) {
          done[episode] = PodcastProgress(
            episodeId: episode,
            channelId: channel,
            position: Duration.zero,
            duration: const Duration(minutes: 45),
            played: true,
            updatedAt: at.toUtc(),
          );
        }
      }
    }
    done['feed-jazz-0'] = PodcastProgress(
      episodeId: 'feed-jazz-0',
      channelId: 'feed-jazz',
      position: const Duration(minutes: 12),
      duration: const Duration(minutes: 45),
      updatedAt: now.toUtc(),
    );
    return computePodcastStats(
      listens: listens,
      progress: done,
      period: period,
      now: now,
    );
  }

  ProviderContainer statsContainer(PodcastStats stats) =>
      createProviderContainer(
        overrides: [
          podcastStatsProvider.overrideWith((ref, period) async => stats),
        ],
      );

  testWidgets('podcast statistics page', (tester) async {
    final stats = podcastStats(StatsPeriod.month);
    expect(stats.listened, greaterThan(const Duration(hours: 5)));
    await pump(
      tester,
      statsContainer(stats),
      const PodcastStatsPage(),
      size: const Size(430, 3400),
    );
    expect(find.text('Podcast statistics'), findsOneWidget);
    expect(find.text('Episodes listened'), findsOneWidget);
    expect(find.text('Most listened shows'), findsOneWidget);
    expect(find.text('Time per show'), findsOneWidget);
    expect(find.text('Recently listened'), findsOneWidget);
    await _shot(tester, 'podcast-statistics');
  });

  testWidgets('podcast statistics page, empty', (tester) async {
    final empty = computePodcastStats(
      listens: const [],
      progress: const {},
      period: StatsPeriod.month,
      now: now,
    );
    await pump(tester, statsContainer(empty), const PodcastStatsPage());
    expect(find.text('No podcast listening yet'), findsOneWidget);
  });

  group('in French', () {
    setUp(() async {
      await S.load(const Locale('fr'));
    });
    tearDown(() async {
      await S.load(const Locale('en'));
    });

    testWidgets('podcasts tab and statistics are translated', (tester) async {
      final c = container(serverSupported: false, playing: 's1');
      await pump(tester, c, const PodcastsPage(), locale: const Locale('fr'));
      expect(find.text('Derniers épisodes'), findsOneWidget);
      expect(find.text('Abonnements'), findsOneWidget);
      expect(find.textContaining('Les flux ajoutés ici'), findsOneWidget);
      expect(find.text('Latest episodes'), findsNothing);
      await _shot(tester, 'podcasts-home-fr');
    });

    testWidgets('episodes show French dates and durations', (tester) async {
      final c = container(serverSupported: false, playing: 's1');
      await pump(
        tester,
        c,
        PodcastChannelPage(channel: localChannels.first),
        locale: const Locale('fr'),
      );
      expect(
        find.text('4 épisodes · 3 non écouté(s) · Sur cet appareil'),
        findsOneWidget,
      );
      expect(find.textContaining('restant'), findsOneWidget);
    });

    testWidgets('podcast statistics are translated', (tester) async {
      final stats = podcastStats(StatsPeriod.month);
      await pump(
        tester,
        statsContainer(stats),
        const PodcastStatsPage(),
        size: const Size(430, 3400),
        locale: const Locale('fr'),
      );
      expect(find.text('Statistiques des podcasts'), findsOneWidget);
      expect(find.text('Temps d’écoute'), findsOneWidget);
      expect(find.text('Émissions les plus écoutées'), findsOneWidget);
      expect(find.text('30 jours'), findsOneWidget);
      await _shot(tester, 'podcast-statistics-fr');
    });
  });

  group('on the TV', () {
    const tvSize = Size(960, 540);

    Widget tvPage(Widget page) => ColoredBox(
      color: TvTokens.pageBackground,
      child: Theme(
        data: Themes.of(ColorTheme.oxblood, tv: true),
        child: Material(color: Colors.transparent, child: page),
      ),
    );

    testWidgets('podcasts page', (tester) async {
      final c = container(serverSupported: false, playing: 's1');
      await pump(
        tester,
        c,
        tvPage(const TvPodcastsPage()),
        size: tvSize,
      );
      expect(find.text('Podcasts'), findsOneWidget);
      expect(find.text('Your podcasts'), findsOneWidget);
      expect(find.text('Jazz Sessions'), findsOneWidget);
      expect(find.text('Latest episodes'), findsOneWidget);
      expect(find.text('Statistics'), findsOneWidget);
      await _shot(tester, 'tv-podcasts');
    });

    testWidgets('podcasts page in French', (tester) async {
      await S.load(const Locale('fr'));
      addTearDown(() async {
        await S.load(const Locale('en'));
      });
      final c = container(serverSupported: false, playing: 's1');
      await pump(
        tester,
        c,
        tvPage(const TvPodcastsPage()),
        size: tvSize,
        locale: const Locale('fr'),
      );
      expect(find.text('Vos podcasts'), findsOneWidget);
      expect(find.text('Ajouter un podcast'), findsOneWidget);
    });

    testWidgets('episodes page', (tester) async {
      final c = container(serverSupported: false, playing: 's1');
      await pump(
        tester,
        c,
        tvPage(TvPodcastChannelPage(channel: localChannels.first)),
        size: tvSize,
      );
      expect(find.text('Pourquoi les chats ronronnent-ils ?'), findsOneWidget);
      expect(find.text('Play next'), findsOneWidget);
      await _shot(tester, 'tv-podcast-episodes');
    });

    testWidgets('statistics page scrolls with the remote', (tester) async {
      final stats = podcastStats(StatsPeriod.month);
      await pump(
        tester,
        statsContainer(stats),
        tvPage(const TvPodcastStatsPage()),
        size: tvSize,
      );
      expect(find.text('Podcast statistics'), findsOneWidget);
      await _shot(tester, 'tv-podcast-statistics');
      final scrollable = tester.state<ScrollableState>(
        find.byType(Scrollable).first,
      );
      expect(scrollable.position.pixels, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(scrollable.position.pixels, greaterThan(0));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(scrollable.position.pixels, 0);
    });

    testWidgets('the add dialog takes a feed address', (tester) async {
      final c = container(serverSupported: false);
      await pump(tester, c, tvPage(const TvPodcastsPage()), size: tvSize);
      await tester.tap(find.text('Add podcast'));
      await tester.pumpAndSettle();
      expect(find.text('RSS feed address'), findsOneWidget);
      expect(find.text('Save on the server'), findsNothing);
    });
  });

  testWidgets('without the right to manage, the server is not offered', (
    tester,
  ) async {
    final c = container(serverSupported: true, canManage: false);
    await pump(tester, c, const PodcastsPage());
    await tester.tap(find.byTooltip('Add podcast'));
    await tester.pumpAndSettle();
    expect(find.text('On the server'), findsNothing);
    expect(find.textContaining('kept on this device'), findsOneWidget);
  });
}
