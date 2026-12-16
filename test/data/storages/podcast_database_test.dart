import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/src/data/storages/download_database.dart';
import 'package:jplayer/src/data/storages/podcast_database.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();

  late Database db;
  late PodcastDatabase podcasts;

  setUp(() async {
    db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    for (final file in const [
      'podcasts_v23.sql',
      'podcast_progress_v23.sql',
      'podcast_listens_v24.sql',
    ]) {
      await db.execute(File('assets/db/migrations/$file').readAsStringSync());
    }
    podcasts = PodcastDatabase(
      DownloadDatabase(serverId: 's', userId: 'u', db: db),
      userId: 'u',
    );
  });

  tearDown(() => db.close());

  PodcastListen listen(DateTime at, int minutes, {String episode = 'e1'}) =>
      PodcastListen(
        episodeId: episode,
        channelId: 'c1',
        episodeTitle: 'Title $episode',
        channelTitle: 'Show',
        at: at,
        listened: Duration(minutes: minutes),
      );

  test('listening time in the same hour is added up', () async {
    await podcasts.addListen(listen(DateTime.utc(2025, 6, 1, 8, 5), 10));
    await podcasts.addListen(listen(DateTime.utc(2025, 6, 1, 8, 50), 5));
    final rows = await podcasts.listens();
    expect(rows, hasLength(1));
    expect(rows.single.listened, const Duration(minutes: 15));
    expect(rows.single.at, DateTime.utc(2025, 6, 1, 8));
    expect(rows.single.episodeTitle, 'Title e1');
  });

  test('another hour or episode is another row, oldest first', () async {
    await podcasts.addListen(listen(DateTime.utc(2025, 6, 1, 9), 10));
    await podcasts.addListen(listen(DateTime.utc(2025, 6, 1, 8), 10));
    await podcasts.addListen(
      listen(DateTime.utc(2025, 6, 1, 8), 3, episode: 'e2'),
    );
    final rows = await podcasts.listens();
    expect(rows, hasLength(3));
    expect(rows.first.at, DateTime.utc(2025, 6, 1, 8));
    expect(rows.last.at, DateTime.utc(2025, 6, 1, 9));
  });

  test('nothing is stored for an empty listen or without a user', () async {
    await podcasts.addListen(listen(DateTime.utc(2025, 6, 1, 8), 0));
    expect(await podcasts.listens(), isEmpty);
    final anonymous = PodcastDatabase(DownloadDatabase(serverId: 's', db: db));
    await anonymous.addListen(listen(DateTime.utc(2025, 6, 1, 8), 5));
    expect(await podcasts.listens(), isEmpty);
  });

  test('deleting the user wipes the listening history too', () async {
    await podcasts.addListen(listen(DateTime.utc(2025, 6, 1, 8), 5));
    await podcasts.deleteForUser();
    expect(await podcasts.listens(), isEmpty);
  });
}
