import 'dart:io';

import 'backup_entry.dart';

abstract class CloudBackupDatasource {
  String? get currentUserEmail;

  /// Silently restores a prior session without showing any UI.
  Future<String?> tryRestoreSilentSession();

  /// Alias for [tryRestoreSilentSession] kept for existing callers.
  Future<String?> initializeAndRestoreSession();

  Future<String?> signIn();

  Future<void> signOut();

  Future<List<BackupEntry>> listBackups();

  Future<BackupEntry> uploadBackup(
    File snapshotFile, {
    required String fileName,
  });

  Future<File> downloadBackup(String fileId, {required String targetPath});

  Future<void> deleteBackup(String fileId);
}
