import 'dart:io';

import 'backup_entry.dart';

abstract class CloudBackupDatasource {
  String? get currentUserEmail;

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
