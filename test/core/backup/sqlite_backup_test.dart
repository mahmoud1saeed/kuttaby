import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/backup/backup_constants.dart';
import 'package:kuttaby/core/backup/sqlite_backup_validator.dart';
import 'package:kuttaby/core/backup/sqlite_snapshot_service.dart';
import 'package:kuttaby/core/database/app_database.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

void main() {
  late Directory tempDir;
  const validator = SqliteBackupValidator();

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('kuttaby_backup_test_');
  });

  tearDown(() {
    if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
  });

  test(
    'local backup naming and allowed extensions support .kuttaby and .sqlite',
    () {
      final name = BackupConstants.formatLocalFileName(DateTime(2026, 4, 9));
      expect(name, equals('kuttaby_backup_2026-04-09.kuttaby'));
      expect(BackupConstants.isAllowedLocalExtension(name), isTrue);
      expect(BackupConstants.isAllowedLocalExtension('old.KUTTABY'), isTrue);
      expect(BackupConstants.isAllowedLocalExtension('legacy.sqlite'), isTrue);
      expect(BackupConstants.isAllowedLocalExtension('notes.txt'), isFalse);
      expect(BackupConstants.isAllowedLocalExtension('data.db'), isFalse);
    },
  );

  test('VACUUM INTO creates valid snapshot passing integrity check', () async {
    final dbFile = File(p.join(tempDir.path, 'live.sqlite'));
    final snapshotPath = p.join(
      tempDir.path,
      'kuttaby_backup_2026-04-09.kuttaby',
    );
    final db = AppDatabase(NativeDatabase(dbFile));
    await db
        .into(db.schedulesTable)
        .insert(
          SchedulesTableCompanion.insert(
            name: 'صباحي صبيان',
            category: 'boys',
            days: 'sat,mon',
            startTime: '08:00',
            endTime: '10:00',
          ),
        );

    final service = SqliteSnapshotService(
      validator: validator,
      getDatabase: () => db,
      getDatabasePath: () async => dbFile.path,
      schemaVersion: db.schemaVersion,
      closeAndReopen: (replace) async => replace(),
      getTempDirectory: () async => tempDir,
    );

    final result = await service.createSnapshot(targetPath: snapshotPath);
    expect(result, isA<Success<File>>());
    final snapFile = (result as Success<File>).data;
    expect(snapFile.existsSync(), isTrue);

    final validation = validator.validateFile(
      snapFile,
      maxSchemaVersion: db.schemaVersion,
    );
    expect(validation, isA<Success<int>>());
    expect((validation as Success<int>).data, equals(db.schemaVersion));

    await db.close();
  });

  test('rejects corrupt non-SQLite file', () {
    final badFile = File(p.join(tempDir.path, 'corrupt.sqlite'))
      ..writeAsStringSync('not a real sqlite database file');
    final result = validator.validateFile(badFile, maxSchemaVersion: 2);
    expect(result, isA<Err<int>>());
  });

  test('rejects empty file and missing file', () {
    final missing = File(p.join(tempDir.path, 'missing.sqlite'));
    expect(
      validator.validateFile(missing, maxSchemaVersion: 2),
      isA<Err<int>>(),
    );

    final empty = File(p.join(tempDir.path, 'empty.sqlite'))..createSync();
    expect(validator.validateFile(empty, maxSchemaVersion: 2), isA<Err<int>>());
  });

  test('rejects user_version 0 and user_version newer than app schema', () {
    final v0File = File(p.join(tempDir.path, 'v0.sqlite'));
    sqlite3.open(v0File.path).close();
    expect(
      validator.validateFile(v0File, maxSchemaVersion: 2),
      isA<Err<int>>(),
    );

    final v99File = File(p.join(tempDir.path, 'v99.sqlite'));
    final raw = sqlite3.open(v99File.path);
    raw.execute('PRAGMA user_version = 99;');
    raw.close();
    expect(
      validator.validateFile(v99File, maxSchemaVersion: 2),
      isA<Err<int>>(),
    );
  });

  test('replaceDatabaseFile deletes old wal/shm sidecars cleanly', () async {
    final targetPath = p.join(tempDir.path, 'target.sqlite');
    final sourcePath = p.join(tempDir.path, 'source.sqlite');
    final wal = File('$targetPath-wal')..writeAsStringSync('wal');
    final shm = File('$targetPath-shm')..writeAsStringSync('shm');
    File(targetPath).writeAsStringSync('old');
    final source = File(sourcePath)..writeAsStringSync('new');

    await SqliteSnapshotService.replaceDatabaseFile(
      source: source,
      targetDbPath: targetPath,
    );

    expect(wal.existsSync(), isFalse);
    expect(shm.existsSync(), isFalse);
    expect(File(targetPath).readAsStringSync(), equals('new'));
  });
}
