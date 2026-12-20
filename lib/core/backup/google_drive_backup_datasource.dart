import 'dart:io';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;

import 'auth_http_client.dart';
import 'backup_constants.dart';
import 'backup_entry.dart';
import 'cloud_backup_datasource.dart';
import 'google_drive_auth_session.dart';

class GoogleDriveBackupDatasource implements CloudBackupDatasource {
  GoogleDriveBackupDatasource({
    GoogleSignIn? googleSignIn,
    String? serverClientId,
  }) : _session = GoogleDriveAuthSession(
         googleSignIn: googleSignIn,
         serverClientId: serverClientId,
       );

  final GoogleDriveAuthSession _session;

  @override
  String? get currentUserEmail => _session.currentUserEmail;

  @override
  Future<String?> tryRestoreSilentSession() =>
      _session.tryRestoreSilentSession();

  @override
  Future<String?> initializeAndRestoreSession() => tryRestoreSilentSession();

  @override
  Future<String?> signIn() => _session.signIn();

  @override
  Future<void> signOut() => _session.signOut();

  BackupEntry _toEntry(drive.File f, String fallback) => BackupEntry(
    id: f.id ?? '',
    name: f.name ?? fallback,
    createdAt: f.createdTime ?? DateTime.now(),
    sizeBytes: f.size == null ? null : int.tryParse(f.size!),
  );

  @override
  Future<List<BackupEntry>> listBackups() => _withApi(false, (api) async {
    final res = await api.files.list(
      spaces: BackupConstants.driveAppDataSpace,
      q: "name contains '${BackupConstants.filePrefix}' and trashed = false",
      orderBy: 'createdTime desc',
      $fields: 'files(id,name,createdTime,size)',
    );
    return [
      for (final f in res.files ?? const <drive.File>[])
        if (f.id != null) _toEntry(f, 'نسخة احتياطية'),
    ];
  });

  @override
  Future<BackupEntry> uploadBackup(File file, {required String fileName}) =>
      _withApi(false, (api) async {
        final meta = drive.File(
          name: fileName,
          parents: const [BackupConstants.driveAppDataSpace],
          mimeType: BackupConstants.mimeType,
        );
        final media = drive.Media(
          file.openRead(),
          await file.length(),
          contentType: BackupConstants.mimeType,
        );
        final created = await api.files.create(
          meta,
          uploadMedia: media,
          $fields: 'id,name,createdTime,size',
        );
        return _toEntry(created, fileName);
      });

  @override
  Future<File> downloadBackup(String fileId, {required String targetPath}) =>
      _withApi(true, (api) async {
        final media = await api.files.get(
          fileId,
          downloadOptions: drive.DownloadOptions.fullMedia,
        );
        final outFile = File(targetPath);
        await (media as drive.Media).stream.pipe(outFile.openWrite());
        return outFile;
      });

  @override
  Future<void> deleteBackup(String fileId) =>
      _withApi(false, (api) => api.files.delete(fileId));

  Future<T> _withApi<T>(
    bool promptIfNecessary,
    Future<T> Function(drive.DriveApi api) action,
  ) async {
    final headers = await _session.getHeaders(
      promptIfNecessary: promptIfNecessary,
    );
    final client = AuthHttpClient(headers);
    try {
      return await action(drive.DriveApi(client));
    } finally {
      client.close();
    }
  }
}
