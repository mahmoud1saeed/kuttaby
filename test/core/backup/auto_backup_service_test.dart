import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/backup/auto_backup_service.dart';
import 'package:kuttaby/core/backup/backup_entry.dart';
import 'package:kuttaby/core/backup/backup_preferences.dart';
import 'package:kuttaby/core/backup/cloud_backup_datasource.dart';
import 'package:kuttaby/core/backup/drive_backup_manager.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:mocktail/mocktail.dart';

class _MockManager extends Mock implements DriveBackupManager {}

class _MockCloud extends Mock implements CloudBackupDatasource {}

class _MockConnectivity extends Mock implements Connectivity {}

class _FakePrefs implements BackupPreferences {
  @override
  bool hasPendingBackup = false;

  @override
  DateTime? lastBackupAt;

  @override
  String? googleAccountEmail;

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
  late _MockManager manager;
  late _MockCloud cloud;
  late _MockConnectivity connectivity;
  late _FakePrefs prefs;
  late AutoBackupService service;

  setUp(() {
    manager = _MockManager();
    cloud = _MockCloud();
    connectivity = _MockConnectivity();
    prefs = _FakePrefs()..googleAccountEmail = 'sheikh@example.com';
    service = AutoBackupService(
      manager: manager,
      cloudDatasource: cloud,
      preferences: prefs,
      connectivity: connectivity,
    );
  });

  test('does not upload when hasPendingBackup is false', () async {
    prefs.hasPendingBackup = false;
    when(() => cloud.currentUserEmail).thenReturn('sheikh@example.com');

    final ran = await service.tryBackupIfPending();
    expect(ran, isFalse);
    verifyNever(() => manager.uploadAndPrune());
  });

  test('does not upload when offline', () async {
    prefs.hasPendingBackup = true;
    when(() => cloud.currentUserEmail).thenReturn('sheikh@example.com');
    when(() => connectivity.checkConnectivity())
        .thenAnswer((_) async => const [ConnectivityResult.none]);

    final ran = await service.tryBackupIfPending();
    expect(ran, isFalse);
    verifyNever(() => manager.uploadAndPrune());
  });

  test('uploads when online, signed in, and dirty flag is true', () async {
    prefs.hasPendingBackup = true;
    when(() => cloud.currentUserEmail).thenReturn('sheikh@example.com');
    when(() => connectivity.checkConnectivity())
        .thenAnswer((_) async => const [ConnectivityResult.wifi]);
    when(() => manager.uploadAndPrune()).thenAnswer(
      (_) async => Success(
        BackupEntry(
          id: '1',
          name: 'kuttaby_backup.sqlite',
          createdAt: DateTime(2026, 12, 20),
        ),
      ),
    );

    final ran = await service.tryBackupIfPending();
    expect(ran, isTrue);
    verify(() => manager.uploadAndPrune()).called(1);
  });
}
