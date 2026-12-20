import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/backup/backup_entry.dart';
import 'package:kuttaby/core/backup/backup_preferences.dart';
import 'package:kuttaby/core/backup/cloud_backup_datasource.dart';
import 'package:kuttaby/core/backup/drive_backup_manager.dart';
import 'package:kuttaby/core/backup/sqlite_snapshot_service.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path/path.dart' as p;

class _MockCloudDatasource extends Mock implements CloudBackupDatasource {}

class _MockSnapshotService extends Mock implements SqliteSnapshotService {}

class _FakeBackupPreferences implements BackupPreferences {
  @override
  bool hasPendingBackup = true;

  @override
  DateTime? lastBackupAt;

  @override
  String? googleAccountEmail = 'sheikh@example.com';

  @override
  Future<void> setGoogleAccountEmail(String? email) async =>
      googleAccountEmail = email;

  @override
  Future<void> setHasPendingBackup(bool value) async =>
      hasPendingBackup = value;

  @override
  Future<void> setLastBackupAt(DateTime timestamp) async =>
      lastBackupAt = timestamp;
}

void main() {
  late Directory tempDir;
  late _MockCloudDatasource cloud;
  late _MockSnapshotService snapshots;
  late _FakeBackupPreferences prefs;
  late DriveBackupManager manager;

  setUpAll(() {
    registerFallbackValue(File(''));
  });

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('kuttaby_drive_mgr_test_');
    cloud = _MockCloudDatasource();
    snapshots = _MockSnapshotService();
    prefs = _FakeBackupPreferences();
    manager = DriveBackupManager(
      cloudDatasource: cloud,
      snapshotService: snapshots,
      preferences: prefs,
      getTempDirectory: () async => tempDir,
    );
  });

  tearDown(() {
    if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
  });

  test(
    'uploadAndPrune keeps latest 3 backups and deletes older ones',
    () async {
      final snapFile = File(p.join(tempDir.path, 'snap.sqlite'))
        ..writeAsStringSync('db');
      final now = DateTime(2026, 12, 20, 10, 0);
      final entries = [
        for (var i = 0; i < 5; i++)
          BackupEntry(
            id: 'id_$i',
            name: 'kuttaby_backup_$i.sqlite',
            createdAt: now.subtract(Duration(hours: i)),
          ),
      ];

      when(() => snapshots.createSnapshot())
          .thenAnswer((_) async => Success(snapFile));
      when(() => cloud.uploadBackup(any(), fileName: any(named: 'fileName')))
          .thenAnswer((_) async => entries.first);
      when(() => cloud.listBackups())
          .thenAnswer((_) async => entries.reversed.toList());
      when(() => cloud.deleteBackup(any())).thenAnswer((_) async {});

      final result = await manager.uploadAndPrune(now: now);
      expect(result, isA<Success<BackupEntry>>());
      expect(prefs.hasPendingBackup, isFalse);
      expect(prefs.lastBackupAt, equals(now));

      verify(() => cloud.deleteBackup('id_3')).called(1);
      verify(() => cloud.deleteBackup('id_4')).called(1);
      verifyNever(() => cloud.deleteBackup('id_0'));
      verifyNever(() => cloud.deleteBackup('id_1'));
      verifyNever(() => cloud.deleteBackup('id_2'));
      expect(snapFile.existsSync(), isFalse);
    },
  );

  test('uploadAndPrune preserves dirty flag when upload fails', () async {
    final snapFile = File(p.join(tempDir.path, 'snap_fail.sqlite'))
      ..writeAsStringSync('db');
    when(() => snapshots.createSnapshot())
        .thenAnswer((_) async => Success(snapFile));
    when(() => cloud.uploadBackup(any(), fileName: any(named: 'fileName')))
        .thenThrow(Exception('network error'));

    final result = await manager.uploadAndPrune();
    expect(result, isA<Err<BackupEntry>>());
    expect(prefs.hasPendingBackup, isTrue);
    expect(prefs.lastBackupAt, isNull);
  });

  test(
    'checkForAutoRestoreCandidate returns newest only when DB is empty',
    () async {
      final newest = BackupEntry(
        id: 'new',
        name: 'new.sqlite',
        createdAt: DateTime(2026, 12, 20),
      );
      final older = BackupEntry(
        id: 'old',
        name: 'old.sqlite',
        createdAt: DateTime(2026, 12, 19),
      );
      when(() => cloud.listBackups()).thenAnswer((_) async => [older, newest]);

      when(() => snapshots.isDatabaseEmpty()).thenAnswer((_) async => false);
      final nonEmpty = await manager.checkForAutoRestoreCandidate();
      expect((nonEmpty as Success<BackupEntry?>).data, isNull);

      when(() => snapshots.isDatabaseEmpty()).thenAnswer((_) async => true);
      final empty = await manager.checkForAutoRestoreCandidate();
      expect((empty as Success<BackupEntry?>).data, equals(newest));
    },
  );
}
