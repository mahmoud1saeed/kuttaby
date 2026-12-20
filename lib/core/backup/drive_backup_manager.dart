import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../errors/failures.dart';
import '../errors/result.dart';
import 'backup_constants.dart';
import 'backup_entry.dart';
import 'backup_error_formatter.dart';
import 'backup_preferences.dart';
import 'cloud_backup_datasource.dart';
import 'sqlite_snapshot_service.dart';

class DriveBackupManager {
  const DriveBackupManager({
    required this.cloudDatasource,
    required this.snapshotService,
    required this.preferences,
    this.getTempDirectory,
  });

  final CloudBackupDatasource cloudDatasource;
  final SqliteSnapshotService snapshotService;
  final BackupPreferences preferences;
  final Future<Directory> Function()? getTempDirectory;

  Future<Result<String?>> tryRestoreSilentSession() async {
    try {
      return Success(await cloudDatasource.tryRestoreSilentSession());
    } catch (e) {
      return Err(_dbErr('تعذر استعادة جلسة Google', e));
    }
  }

  Future<Result<String?>> signIn() async {
    try {
      final email = await cloudDatasource.signIn();
      await preferences.setGoogleAccountEmail(email);
      return Success(email);
    } on UnsupportedError catch (e) {
      return Err(ValidationFailure(e.message ?? 'غير مدعوم'));
    } catch (e) {
      return Err(_dbErr('تعذر تسجيل الدخول إلى حساب Google', e));
    }
  }

  Future<Result<void>> signOut() async {
    try {
      await cloudDatasource.signOut();
      await preferences.setGoogleAccountEmail(null);
      return const Success(null);
    } catch (e) {
      return Err(_dbErr('تعذر تسجيل الخروج', e));
    }
  }

  Future<Result<List<BackupEntry>>> listBackups() async {
    try {
      final items = await cloudDatasource.listBackups();
      final sorted = [...items]
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return Success(sorted);
    } catch (e) {
      return Err(_dbErr('تعذر جلب النسخ الاحتياطية من Google Drive', e));
    }
  }

  Future<Result<BackupEntry>> uploadAndPrune({DateTime? now}) async {
    File? snapshotFile;
    try {
      final timestamp = now ?? DateTime.now();
      final snapshotResult = await snapshotService.createSnapshot();
      if (snapshotResult is Err<File>) return Err(snapshotResult.failure);
      snapshotFile = (snapshotResult as Success<File>).data;

      final fileName = BackupConstants.formatFileName(timestamp);
      final uploaded = await cloudDatasource.uploadBackup(
        snapshotFile,
        fileName: fileName,
      );
      final all = await cloudDatasource.listBackups();
      final sorted = [...all]
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      for (final old in sorted.skip(BackupConstants.maxRetainedDriveBackups)) {
        await cloudDatasource.deleteBackup(old.id);
      }
      await preferences.setHasPendingBackup(false);
      await preferences.setLastBackupAt(timestamp);
      return Success(uploaded);
    } catch (e) {
      return Err(_dbErr('تعذر رفع النسخة الاحتياطية إلى Google Drive', e));
    } finally {
      if (snapshotFile != null && snapshotFile.existsSync()) {
        snapshotFile.deleteSync();
      }
    }
  }

  Future<Result<BackupEntry?>> checkForAutoRestoreCandidate() async {
    final bool isEmpty;
    try {
      isEmpty = await snapshotService.isDatabaseEmpty();
    } catch (_) {
      return const Err(DatabaseFailure('تعذر فحص النسخ الاحتياطية المتاحة'));
    }
    if (!isEmpty) return const Success(null);
    final listResult = await listBackups();
    return listResult.fold(
      onSuccess: (items) => Success(items.isEmpty ? null : items.first),
      onFailure: Err.new,
    );
  }

  Future<Result<void>> restoreFromDrive(String fileId) async {
    File? downloaded;
    try {
      final dir = await (getTempDirectory ?? getTemporaryDirectory)();
      final targetPath = p.join(dir.path, 'kuttaby_drive_restore.sqlite');
      downloaded = await cloudDatasource.downloadBackup(
        fileId,
        targetPath: targetPath,
      );
      final restored = await snapshotService.restoreFromFile(downloaded);
      if (restored is Success<void>) {
        await preferences.setHasPendingBackup(false);
      }
      return restored;
    } catch (e) {
      return Err(_dbErr('تعذر تنزيل النسخة الاحتياطية من Google Drive', e));
    } finally {
      if (downloaded != null && downloaded.existsSync()) {
        downloaded.deleteSync();
      }
    }
  }

  DatabaseFailure _dbErr(String prefix, Object error) =>
      DatabaseFailure(BackupErrorFormatter.format(prefix, error));
}
