import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:jplayer/src/core/downloads/download_paths.dart';
import 'package:jplayer/src/data/storages/download_database.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

/// Keeps a copy of the listening statistics outside the app's private
/// storage — in the folder the user picked for downloads — so they survive
/// app reinstalls and system updates, and brings them back when the local
/// database turns out to be empty.
class StatsBackupStore {
  StatsBackupStore(this._owner);

  static const fileName = 'jellybox_stats_backup.json';

  /// Everything that makes up "statistics": what was played, when, for how
  /// long, plus the podcast subscriptions, positions and listening time.
  static const _tables = [
    'SongPlays',
    'PlayedSongs',
    'PodcastFeeds',
    'PodcastProgress',
    'PodcastListens',
  ];

  final DownloadDatabase _owner;

  Future<File> _backupFile() async {
    final root = await DownloadPaths.init();
    return File(p.join(p.dirname(root), fileName));
  }

  Future<void> export() async {
    try {
      final db = await _owner.database;
      final dump = <String, dynamic>{};
      for (final table in _tables) {
        dump[table] = await db.query(table);
      }
      final file = await _backupFile();
      await file.parent.create(recursive: true);
      await file.writeAsString(jsonEncode(dump), flush: true);
    } on Object catch (error) {
      debugPrint('StatsBackup: export failed: $error');
    }
  }

  /// Reads the backup back in when the database holds no statistics at all,
  /// as after a reinstall. Rows that are already there are left alone.
  Future<bool> importIfEmpty() async {
    try {
      final file = await _backupFile();
      if (!await file.exists()) return false;
      final db = await _owner.database;
      final plays = Sqflite.firstIntValue(
        await db.rawQuery('SELECT COUNT(*) FROM SongPlays'),
      );
      final listens = Sqflite.firstIntValue(
        await db.rawQuery('SELECT COUNT(*) FROM PodcastListens'),
      );
      if ((plays ?? 0) > 0 || (listens ?? 0) > 0) return false;

      final dump = jsonDecode(await file.readAsString());
      if (dump is! Map<String, dynamic>) return false;
      final batch = db.batch();
      for (final table in _tables) {
        final rows = dump[table];
        if (rows is! List) continue;
        for (final row in rows) {
          if (row is Map<String, dynamic>) {
            batch.insert(
              table,
              row,
              conflictAlgorithm: ConflictAlgorithm.ignore,
            );
          }
        }
      }
      await batch.commit(noResult: true);
      debugPrint('StatsBackup: restored statistics from ${file.path}');
      return true;
    } on Object catch (error) {
      debugPrint('StatsBackup: import failed: $error');
      return false;
    }
  }
}
