import 'dart:io';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;

import 'auth_http_client.dart';
import 'backup_constants.dart';
import 'backup_entry.dart';
import 'cloud_backup_datasource.dart';

class GoogleDriveBackupDatasource implements CloudBackupDatasource {
  GoogleDriveBackupDatasource({
    GoogleSignIn? googleSignIn,
    String? serverClientId,
  }) : _googleSignIn = googleSignIn ?? GoogleSignIn.instance,
       _serverClientId = _normalizeClientId(
         serverClientId ?? BackupConstants.googleServerClientId,
       );

  final GoogleSignIn _googleSignIn;
  final String? _serverClientId;
  bool _initialized = false;
  GoogleSignInAccount? _account;

  static String? _normalizeClientId(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }

  @override
  String? get currentUserEmail => _account?.email;

  Future<void> _ensureInit() async {
    if (_initialized) return;
    await _googleSignIn.initialize(serverClientId: _serverClientId);
    _initialized = true;
  }

  @override
  Future<String?> initializeAndRestoreSession() async {
    await _ensureInit();
    final attempt = _googleSignIn.attemptLightweightAuthentication();
    if (attempt != null) _account = await attempt;
    return _account?.email;
  }

  @override
  Future<String?> signIn() async {
    await _ensureInit();
    if (!_googleSignIn.supportsAuthenticate()) {
      throw UnsupportedError('تسجيل الدخول بـ Google غير مدعوم على هذا الجهاز');
    }
    _account = await _googleSignIn.authenticate(
      scopeHint: const [BackupConstants.driveAppDataScope],
    );
    try {
      await _getHeaders(promptIfNecessary: true);
    } catch (_) {
      _account = null;
      rethrow;
    }
    return _account?.email;
  }

  @override
  Future<void> signOut() async {
    await _ensureInit();
    await _googleSignIn.signOut();
    _account = null;
  }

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

  Future<Map<String, String>> _getHeaders({
    required bool promptIfNecessary,
  }) async {
    final account = _account;
    if (account == null) throw StateError('يرجى تسجيل الدخول بحساب Google');
    const scopes = [BackupConstants.driveAppDataScope];
    final client = account.authorizationClient;
    final auth =
        await client.authorizationForScopes(scopes) ??
        (promptIfNecessary ? await client.authorizeScopes(scopes) : null);
    if (auth == null) throw StateError('لم يتم منح صلاحية Google Drive');
    return {'Authorization': 'Bearer ${auth.accessToken}'};
  }

  Future<T> _withApi<T>(
    bool promptIfNecessary,
    Future<T> Function(drive.DriveApi api) action,
  ) async {
    final headers = await _getHeaders(promptIfNecessary: promptIfNecessary);
    final client = AuthHttpClient(headers);
    try {
      return await action(drive.DriveApi(client));
    } finally {
      client.close();
    }
  }
}
