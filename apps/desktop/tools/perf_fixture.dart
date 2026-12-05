// Copyright (c) 2026 Nex contributors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

// Builds a disposable synthetic library and imports it with the same
// NexBackupArchive restore path the app uses. Never point this at real data:
// the target profile's nex.sqlite is replaced.
//
// Usage:
//   dart run tools/perf_fixture.dart <profile-dir> <backup-out> [notes]

import 'dart:convert';
import 'dart:io';

import 'package:nex_data/nex_data.dart';
import 'package:path/path.dart' as p;

void main(List<String> args) {
  if (args.length < 2 || args.length > 3) {
    stderr.writeln(
      'usage: dart run tools/perf_fixture.dart <profile-dir> <backup-out> [notes]',
    );
    exitCode = 64;
    return;
  }

  final profile = Directory(args[0]).absolute;
  final backupOut = File(args[1]).absolute;
  final count = args.length == 3 ? int.parse(args[2]) : 5000;
  if (count < 1) {
    stderr.writeln('notes must be positive');
    exitCode = 64;
    return;
  }

  final profilePath = p.normalize(profile.path).toLowerCase();
  final realSupport = p
      .normalize(p.join(Platform.environment['APPDATA'] ?? '', 'Nex', 'Nex'))
      .toLowerCase();
  if (!profilePath.contains('perf') && !profilePath.contains('test')) {
    stderr.writeln(
      'refusing a profile path without "perf" or "test": ${profile.path}',
    );
    exitCode = 64;
    return;
  }
  if (profilePath == realSupport ||
      profilePath.startsWith('$realSupport${p.separator}')) {
    stderr.writeln('refusing the live Nex support directory');
    exitCode = 64;
    return;
  }

  profile.createSync(recursive: true);
  final work = Directory.systemTemp.createTempSync('nex-perf-fixture-');
  final media = Directory(p.join(work.path, 'media'))..createSync();
  final db = NexDatabase.open(p.join(work.path, 'nex.sqlite'));
  final repo = SqliteNoteRepository(db);

  try {
    const samples = [
      'meeting notes for project launch',
      'یادداشت جلسه کاری و بررسی گزارش',
      'grocery list: apples, milk, bread',
      'کتاب جدید و نکات مطالعه هفتگی',
      'quick idea regarding desktop architecture',
      'برنامه‌ریزی ماه آینده و اهداف فصلی',
      'release checklist and follow-up tasks',
      'پیگیری کارهای هفته و یادآوری‌ها',
    ];

    final insertWatch = Stopwatch()..start();
    for (var i = 0; i < count; i++) {
      final created = DateTime.now().toUtc().subtract(Duration(seconds: i));
      repo.insert(
        Note(
          id: newUuidV7(),
          type: NoteType.text,
          content: '${samples[i % samples.length]} #${i + 1}',
          createdAt: created,
          updatedAt: created,
          deviceId: 'perf-device',
          rev: 1,
          syncState: SyncState.pending,
        ),
      );
      if (i % 1000 == 999) {
        stdout.writeln('inserted ${i + 1}');
      }
    }
    insertWatch.stop();

    final backup = NexBackupArchive.create(
      database: db,
      mediaDir: media.path,
      backupDir: p.join(work.path, 'backups'),
    );
    backupOut.parent.createSync(recursive: true);
    backup.copySync(backupOut.path);

    final liveDb = p.join(profile.path, 'nex.sqlite');
    for (final suffix in ['', '-wal', '-shm']) {
      final file = File('$liveDb$suffix');
      if (file.existsSync()) file.deleteSync();
    }
    final targetMedia = Directory(p.join(profile.path, 'media'))
      ..createSync(recursive: true);

    final restoreWatch = Stopwatch()..start();
    NexBackupArchive.restore(
      liveDbPath: liveDb,
      mediaDir: targetMedia.path,
      backupFile: backupOut.path,
    );
    restoreWatch.stop();

    final restored = NexDatabase.open(liveDb);
    final rows = restored.db.select(
      'SELECT COUNT(*) AS n FROM notes WHERE deleted_at IS NULL',
    );
    restored.close();

    stdout.writeln(
      jsonEncode({
        'notes': count,
        'insertMs': insertWatch.elapsedMilliseconds,
        'backupBytes': backupOut.lengthSync(),
        'restoreMs': restoreWatch.elapsedMilliseconds,
        'restoredNotes': rows.single['n'],
      }),
    );
  } finally {
    db.close();
    if (work.existsSync()) work.deleteSync(recursive: true);
  }
}
