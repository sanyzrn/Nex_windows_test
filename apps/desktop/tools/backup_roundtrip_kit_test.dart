// Copyright (c) 2026 Nex contributors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

/// Builds the Windows half of the 0.27 backup round-trip kit.
///
/// The library is synthetic and disposable. It is exported through the same
/// desktop store commands the Settings screen calls, restored into two fresh
/// profiles (one per archive), and every count is read back from SQLite.
///
/// Run from `apps/desktop`, never against a real profile:
///
/// ```
/// flutter test tools/backup_roundtrip_kit_test.dart
/// ```
///
/// The archives land in `docs/agent-reports/backup-roundtrip/` so the owner
/// can copy them to the phone. No production backup code is exercised by a
/// different path here than the app itself uses.
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive_io.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nex_core/nex_core.dart';
import 'package:nex_data/nex_data.dart';
import 'package:nex_desktop/core/controller.dart';
import 'package:nex_desktop/nex/features.dart';
import 'package:nex_desktop/nex/store.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('0.27 backup round-trip kit', () async {
    final repoRoot = _findRepoRoot(Directory.current);
    final kitDir = Directory(
      p.join(repoRoot.path, 'docs', 'agent-reports', 'backup-roundtrip'),
    )..createSync(recursive: true);
    final libraryPath = p.join(kitDir.path, 'nex-0.27-roundtrip.nexbak');
    final fullPath = p.join(kitDir.path, 'nex-0.27-roundtrip.nexfull');
    final keyPath = p.join(kitDir.path, 'recovery-key.txt');
    final expectedPath = p.join(kitDir.path, 'expected.json');

    final work = Directory.systemTemp.createTempSync('nex-backup-kit-');
    final inputDir = Directory(p.join(work.path, 'inputs'))..createSync();
    final sourceRoot = Directory(p.join(work.path, 'source'))..createSync();
    final libraryRoot = Directory(p.join(work.path, 'restored-library'))
      ..createSync();
    final fullRoot = Directory(p.join(work.path, 'restored-full'))
      ..createSync();

    final settings = Settings()
      ..theme = 'light'
      ..language = 'fa'
      ..preset = 'circuit'
      ..accentSeed = '#B61615'
      ..uiScale = 1.15
      ..cardDensity = 'readable'
      ..solarCalendar = true
      ..hotkey = 'K'
      ..edge = 'left'
      ..windowMode = 'window'
      ..closeToTray = true;
    final settingsMap = settings.backupSettings();

    late String key;
    late Map<String, dynamic> seeded;
    late Map<String, dynamic> restoredSettings;

    try {
      final photo = _write(inputDir, 'roundtrip-photo.png', _png(true));
      final extraPhoto = _write(inputDir, 'roundtrip-extra.png', _png(false));
      final voice = _write(inputDir, 'roundtrip-voice.wav', _wav());
      final document = _write(
        inputDir,
        'roundtrip-document.pdf',
        _pdf('Nex 0.27 own-file note'),
      );
      final extraDocument = _write(
        inputDir,
        'roundtrip-extra-attachment.pdf',
        _pdf('Nex 0.27 extra attachment'),
      );
      final removedFile = _write(
        inputDir,
        'roundtrip-removed.txt',
        Uint8List.fromList(utf8.encode('removed attachment tombstone\n')),
      );

      // ---- Seed the sample library through the desktop command layer. ----
      final source = NexFeatures(
        await DesktopStore.open(sourceRoot.path, 'kit-source-device'),
      );
      final ids = <String, String>{};

      Future<Note> capture(
        String key,
        String text, {
        bool checklist = false,
      }) async {
        final note = await source.store.call<Note>('capture', {
          'text': text,
          if (checklist) 'checklist': true,
        });
        ids[key] = note.id;
        return note;
      }

      final english = await capture(
        'text-en',
        'NEX-027-RT-01 — English text note for the 0.27 round trip.',
      );
      final persian = await capture(
        'text-fa',
        'NEX-027-RT-02 — یادداشت فارسی برای آزمایش رفت‌وبرگشت پشتیبان.',
      );
      final checklist = await capture(
        'checklist',
        'NEX-027-RT-03\nخرید نان\nCheck milk',
        checklist: true,
      );
      final link = await capture('link', 'https://example.com/nex-027-rt-04');
      final photoNote = await source.store.call<Note>('media', {
        'path': photo.path,
      });
      ids['photo'] = photoNote.id;
      final voiceNote = await source.store.call<Note>('media', {
        'path': voice.path,
      });
      ids['voice'] = voiceNote.id;
      final fileNote = await source.store.call<Note>('media', {
        'path': document.path,
      });
      ids['file'] = fileNote.id;
      final attachHost = await capture(
        'attachments',
        'NEX-027-RT-08 — text note carrying two extra files.',
      );
      final deleted = await capture(
        'deleted',
        'NEX-027-RT-09 — this note should stay deleted after every restore.',
      );

      await source.store.call('caption', {
        'id': photoNote.id,
        'text': 'NEX-027-RT-05 photo caption',
      });
      await source.store.call('caption', {
        'id': voiceNote.id,
        'text': 'NEX-027-RT-06 voice caption',
      });
      await source.store.call('caption', {
        'id': fileNote.id,
        'text': 'NEX-027-RT-07 file caption',
      });

      await source.store.call('tag', {'id': english.id, 'name': 'rt-alpha'});
      await source.store.call('tag', {'id': english.id, 'name': 'rt-shared'});
      await source.store.call('tag', {'id': persian.id, 'name': 'rt-beta'});
      await source.store.call('tag', {'id': persian.id, 'name': 'rt-shared'});
      await source.store.call('tag', {'id': checklist.id, 'name': 'rt-beta'});
      await source.store.call('tag', {'id': attachHost.id, 'name': 'rt-gamma'});

      await source.store.call('pin', {'id': english.id});

      final dueDaily = DateTime.utc(2026, 11, 1, 9);
      final dueWeekly = DateTime.utc(2026, 11, 3, 18, 30);
      final dueMonthly = DateTime.utc(2026, 12, 1, 8);
      final dueOnce = DateTime.utc(2026, 11, 5, 12);
      await source.store.call('remind', {
        'id': english.id,
        'at': dueDaily,
        'repeat': 'daily',
      });
      await source.store.call('remind', {
        'id': checklist.id,
        'at': dueWeekly,
        'repeat': 'weekly',
      });
      await source.store.call('remind', {
        'id': photoNote.id,
        'at': dueMonthly,
        'repeat': 'daily',
      });
      await source.store.call('remind', {
        'id': link.id,
        'at': dueOnce,
        'repeat': 'once',
      });

      await source.store.call<NoteAttachment>('attachMedia', {
        'path': extraPhoto.path,
        'noteId': attachHost.id,
      });
      await source.store.call<NoteAttachment>('attachMedia', {
        'path': extraDocument.path,
        'noteId': attachHost.id,
      });
      final removed = await source.store.call<NoteAttachment>('attachMedia', {
        'path': removedFile.path,
        'noteId': attachHost.id,
      });
      await source.store.call('removeAttachment', {'id': removed.id});
      await source.store.call('delete', {'id': deleted.id});

      // ---- Export through the same commands Settings uses. ----
      await source.store.call<String>('portableBackup', {
        'output': libraryPath,
      });
      key = await source.store.call<String>('fullBackup', {
        'output': fullPath,
        'settings': settingsMap,
      });
      await source.close();

      seeded = _summarize(sourceRoot.path);
      _inspectLibraryArchive(libraryPath, expectedMediaFiles: 6);
      _inspectFullArchive(fullPath);

      // ---- Restore the library-only archive into a fresh profile. ----
      final library = NexFeatures(
        await DesktopStore.open(libraryRoot.path, 'kit-library-device'),
      );
      final libraryRestore = await library.restoreBackup(libraryPath, null);
      expect(libraryRestore, isNull);
      await library.close();

      // ---- Restore the full archive into another fresh profile. ----
      final full = NexFeatures(
        await DesktopStore.open(fullRoot.path, 'kit-full-device'),
      );
      final fullRestore = await full.restoreBackup(fullPath, key);
      expect(fullRestore, isNotNull);
      restoredSettings = fullRestore!;
      await full.close();

      final librarySummary = _summarize(libraryRoot.path);
      final fullSummary = _summarize(fullRoot.path);

      // Counts and every live row's identity must survive both archives.
      expect(librarySummary, equals(seeded));
      expect(fullSummary, equals(seeded));

      // Media arrives as real bytes inside the restored library, never as a
      // stale absolute path from the source profile.
      for (final root in [libraryRoot, fullRoot]) {
        final checks = _verifyMedia(root.path);
        expect(checks, hasLength(5));
        expect(checks.every((check) => check['hashOk'] == true), isTrue);
        expect(checks.every((check) => check['insideMedia'] == true), isTrue);
      }

      // The settings section of the full archive decrypts to what was passed.
      expect(
        restoredSettings['desktopShell'],
        equals(settingsMap['desktopShell']),
      );
      expect(
        restoredSettings['preferences'],
        equals(settingsMap['preferences']),
      );
      expect(restoredSettings['scope'], 'shared');
      final applied = Settings.fromBackup(restoredSettings, Settings());
      expect(applied.theme, 'light');
      expect(applied.language, 'fa');
      expect(applied.preset, 'circuit');
      expect(applied.accentSeed, '#B61615');
      expect(applied.uiScale, 1.15);
      expect(applied.cardDensity, 'readable');
      expect(applied.solarCalendar, isTrue);
      expect(applied.hotkey, 'K');
      expect(applied.edge, 'left');
      expect(applied.closeToTray, isTrue);

      // ---- Write the owner-facing key and expectations. ----
      File(keyPath).writeAsStringSync(
        'Nex 0.27 backup round-trip kit — disposable recovery key\n'
        'This key decrypts only nex-0.27-roundtrip.nexfull (synthetic data).\n\n'
        '$key\n',
      );

      final expected = <String, dynamic>{
        'fixture': 'Nex Windows 0.27 backup round-trip kit',
        'generatedAt': DateTime.now().toUtc().toIso8601String(),
        'source': 'synthetic; no owner data',
        'archives': {
          'library': _fileInfo(libraryPath),
          'full': _fileInfo(fullPath),
          'recoveryKey': File(keyPath)
              .readAsLinesSync()
              .lastWhere((line) => line.trim().isNotEmpty)
              .trim(),
        },
        'counts': seeded,
        'settings': {
          'preferences': settingsMap['preferences'],
          'desktopShellHotkey': settingsMap['desktopShell']['hotkey'],
        },
      };
      File(expectedPath).writeAsStringSync(
        '${const JsonEncoder.withIndent('  ').convert(expected)}\n',
      );

      stdout.writeln(
        const JsonEncoder.withIndent('  ').convert({
          'library': _fileInfo(libraryPath),
          'full': _fileInfo(fullPath),
          'counts': seeded,
        }),
      );
    } finally {
      if (work.existsSync()) work.deleteSync(recursive: true);
    }
  }, timeout: const Timeout(Duration(minutes: 5)));
}

Directory _findRepoRoot(Directory start) {
  var current = start.absolute;
  while (true) {
    if (Directory(p.join(current.path, '.git')).existsSync()) return current;
    final parent = current.parent;
    if (parent.path == current.path) {
      throw StateError('Repository root not found from ${start.path}');
    }
    current = parent;
  }
}

File _write(Directory dir, String name, Uint8List bytes) =>
    File(p.join(dir.path, name))..writeAsBytesSync(bytes);

Uint8List _png(bool transparent) => base64Decode(
  transparent
      ? 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg=='
      : 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
);

Uint8List _wav() {
  const sampleRate = 8000;
  const samples = 800; // 100 ms of 8-bit silence.
  final data = ByteData(44 + samples);
  void ascii(int offset, String value) {
    for (var i = 0; i < value.length; i++) {
      data.setUint8(offset + i, value.codeUnitAt(i));
    }
  }

  ascii(0, 'RIFF');
  data.setUint32(4, 36 + samples, Endian.little);
  ascii(8, 'WAVE');
  ascii(12, 'fmt ');
  data.setUint32(16, 16, Endian.little);
  data.setUint16(20, 1, Endian.little); // PCM
  data.setUint16(22, 1, Endian.little); // mono
  data.setUint32(24, sampleRate, Endian.little);
  data.setUint32(28, sampleRate, Endian.little); // byte rate
  data.setUint16(32, 1, Endian.little); // block align
  data.setUint16(34, 8, Endian.little); // bits per sample
  ascii(36, 'data');
  data.setUint32(40, samples, Endian.little);
  return data.buffer.asUint8List();
}

Uint8List _pdf(String text) {
  final escaped = text
      .replaceAll(r'\', r'\\')
      .replaceAll('(', r'\(')
      .replaceAll(')', r'\)');
  final stream = 'BT /F1 16 Tf 20 100 Td ($escaped) Tj ET';
  final objects = <String>[
    '<< /Type /Catalog /Pages 2 0 R >>',
    '<< /Type /Pages /Kids [3 0 R] /Count 1 >>',
    '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 320 144] '
        '/Contents 4 0 R /Resources << /Font << /F1 5 0 R >> >> >>',
    '<< /Length ${stream.length} >>\nstream\n$stream\nendstream',
    '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>',
  ];
  final out = StringBuffer('%PDF-1.4\n');
  final offsets = <int>[];
  for (var i = 0; i < objects.length; i++) {
    offsets.add(out.length);
    out.write('${i + 1} 0 obj\n${objects[i]}\nendobj\n');
  }
  final xref = out.length;
  out.write('xref\n0 ${objects.length + 1}\n');
  out.write('0000000000 65535 f \n');
  for (final offset in offsets) {
    out.write('${offset.toString().padLeft(10, '0')} 00000 n \n');
  }
  out.write(
    'trailer\n<< /Size ${objects.length + 1} /Root 1 0 R >>\n'
    'startxref\n$xref\n%%EOF\n',
  );
  return Uint8List.fromList(utf8.encode(out.toString()));
}

Map<String, dynamic> _summarize(String root) {
  final dbPath = p.join(root, 'nex.sqlite');
  final mediaDir = p.join(root, 'media');
  final db = sqlite3.open(dbPath, mode: OpenMode.readOnly);
  try {
    int count(String sql) => (db.select(sql).single.values.first as int?) ?? 0;

    final notes = db
        .select(
          'SELECT id, type, content, media_uri, media_hash, due_at, '
          'due_repeat, pinned_at, deleted_at FROM notes ORDER BY id',
        )
        .map(
          (row) => {
            'id': row['id'],
            'type': row['type'],
            'content': row['content'],
            'mediaUri': row['media_uri'],
            'mediaHash': row['media_hash'],
            'dueAt': row['due_at'],
            'dueRepeat': row['due_repeat'],
            'pinned': row['pinned_at'] != null,
            'deleted': row['deleted_at'] != null,
          },
        )
        .toList();
    final attachments = db
        .select(
          'SELECT id, note_id, position, kind, media_uri, media_hash, name, '
          'deleted_at FROM note_attachments ORDER BY note_id, position',
        )
        .map(
          (row) => {
            'id': row['id'],
            'noteId': row['note_id'],
            'position': row['position'],
            'kind': row['kind'],
            'mediaUri': row['media_uri'],
            'mediaHash': row['media_hash'],
            'name': row['name'],
            'deleted': row['deleted_at'] != null,
          },
        )
        .toList();
    final tags = db
        .select('SELECT name FROM tags ORDER BY name')
        .map((row) => row['name'])
        .toList();
    final tagLinks = db
        .select(
          'SELECT n.id AS note_id, t.name AS tag FROM note_tags nt '
          'JOIN notes n ON n.id = nt.note_id '
          'JOIN tags t ON t.id = nt.tag_id '
          'WHERE n.deleted_at IS NULL ORDER BY n.id, t.name',
        )
        .map((row) => '${row['note_id']}:${row['tag']}')
        .toList();

    return {
      'notesLive': count('SELECT COUNT(*) FROM notes WHERE deleted_at IS NULL'),
      'notesDeleted': count(
        'SELECT COUNT(*) FROM notes WHERE deleted_at IS NOT NULL',
      ),
      'notesByType': {
        for (final row in db.select(
          'SELECT type, COUNT(*) AS n FROM notes '
          'WHERE deleted_at IS NULL GROUP BY type ORDER BY type',
        ))
          row['type'] as String: row['n'] as int,
      },
      'tags': tags,
      'tagLinks': tagLinks,
      'reminders': count(
        'SELECT COUNT(*) FROM notes WHERE deleted_at IS NULL '
        'AND due_at IS NOT NULL',
      ),
      'recurring': count(
        'SELECT COUNT(*) FROM notes WHERE deleted_at IS NULL '
        "AND due_at IS NOT NULL AND due_repeat <> 'once'",
      ),
      'due': [
        for (final note in notes)
          if (note['deleted'] == false && note['dueAt'] != null)
            {
              'content': note['content'],
              'dueAt': note['dueAt'],
              'dueRepeat': note['dueRepeat'],
            },
      ],
      'attachmentsLive': count(
        'SELECT COUNT(*) FROM note_attachments a '
        'JOIN notes n ON n.id = a.note_id '
        'WHERE a.deleted_at IS NULL AND n.deleted_at IS NULL',
      ),
      'attachmentsDeleted': count(
        'SELECT COUNT(*) FROM note_attachments WHERE deleted_at IS NOT NULL',
      ),
      'noteMediaLive': count(
        'SELECT COUNT(*) FROM notes WHERE deleted_at IS NULL '
        'AND media_uri IS NOT NULL',
      ),
      'mediaFilesInProfile': Directory(mediaDir).existsSync()
          ? Directory(mediaDir)
                .listSync(recursive: true, followLinks: false)
                .whereType<File>()
                .length
          : 0,
      'notes': notes,
      'attachments': attachments,
    };
  } finally {
    db.dispose();
  }
}

List<Map<String, Object?>> _verifyMedia(String root) {
  final mediaDir = p.join(root, 'media');
  final db = sqlite3.open(p.join(root, 'nex.sqlite'), mode: OpenMode.readOnly);
  final checks = <Map<String, Object?>>[];
  try {
    for (final row in db.select(
      'SELECT id, media_uri, media_hash FROM notes '
      'WHERE deleted_at IS NULL AND media_uri IS NOT NULL',
    )) {
      checks.add(_mediaCheck('note', row, mediaDir));
    }
    for (final row in db.select(
      'SELECT a.id, a.media_uri, a.media_hash FROM note_attachments a '
      'JOIN notes n ON n.id = a.note_id '
      'WHERE a.deleted_at IS NULL AND n.deleted_at IS NULL',
    )) {
      checks.add(_mediaCheck('attachment', row, mediaDir));
    }
  } finally {
    db.dispose();
  }
  return checks;
}

Map<String, Object?> _mediaCheck(String table, Row row, String mediaDir) {
  final uri = row['media_uri'] as String;
  final file = File(uri);
  final exists = file.existsSync();
  final inside = p.isWithin(p.normalize(mediaDir), p.normalize(file.path));
  final hash = exists
      ? sha256.convert(file.readAsBytesSync()).toString()
      : null;
  return {
    'table': table,
    'id': row['id'],
    'file': exists ? p.basename(uri) : uri,
    'bytes': exists ? file.lengthSync() : -1,
    'insideMedia': inside,
    'hashOk': exists && hash == row['media_hash'],
  };
}

void _inspectLibraryArchive(String path, {required int expectedMediaFiles}) {
  final input = InputFileStream(path);
  try {
    final archive = ZipDecoder().decodeStream(input);
    final names = archive.files.where((file) => file.isFile).map((f) => f.name);
    expect(names, contains('meta.json'));
    expect(names, contains('nex.sqlite'));
    expect(
      names.where((name) => name.startsWith('media/')).length,
      expectedMediaFiles,
    );
    final metaEntry = archive.findFile('meta.json');
    expect(metaEntry, isNotNull);
    final meta =
        jsonDecode(utf8.decode(metaEntry!.content as List<int>))
            as Map<String, dynamic>;
    expect(meta['format'], 1);
    expect(meta['mediaFiles'], expectedMediaFiles);
  } finally {
    input.closeSync();
  }
}

void _inspectFullArchive(String path) {
  final input = InputFileStream(path);
  try {
    final archive = ZipDecoder().decodeStream(input);
    final names = archive.files
        .where((file) => file.isFile)
        .map((file) => file.name)
        .toSet();
    expect(names, contains('format.json'));
    expect(names, contains('settings.aes.zip'));
    expect(names, contains('library.nexbak'));
    expect(names, isNot(contains('model.litertlm')));
    final format =
        jsonDecode(
              utf8.decode(
                archive.findFile('format.json')!.content as List<int>,
              ),
            )
            as Map<String, dynamic>;
    expect(format['version'], 1);
  } finally {
    input.closeSync();
  }
}

Map<String, dynamic> _fileInfo(String path) {
  final file = File(path);
  return {
    'name': p.basename(path),
    'bytes': file.lengthSync(),
    'sha256': sha256.convert(file.readAsBytesSync()).toString(),
  };
}
