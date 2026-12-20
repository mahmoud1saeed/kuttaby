import 'package:google_sign_in/google_sign_in.dart';

import 'backup_constants.dart';

class GoogleDriveAuthSession {
  GoogleDriveAuthSession({GoogleSignIn? googleSignIn, String? serverClientId})
    : _googleSignIn = googleSignIn ?? GoogleSignIn.instance,
      _serverClientId = _normalizeClientId(
        serverClientId ?? BackupConstants.googleServerClientId,
      );

  static const List<String> _scopes = [BackupConstants.driveAppDataScope];

  final GoogleSignIn _googleSignIn;
  final String? _serverClientId;
  bool _initialized = false;
  GoogleSignInAccount? _account;

  static String? _normalizeClientId(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }

  String? get currentUserEmail => _account?.email;

  Future<void> _ensureInit() async {
    if (_initialized) return;
    await _googleSignIn.initialize(serverClientId: _serverClientId);
    _initialized = true;
  }

  /// Restores a session and Drive scope silently; never shows sign-in UI.
  Future<String?> tryRestoreSilentSession() async {
    try {
      var account = _account;
      if (account == null) {
        await _ensureInit();
        final attempt = _googleSignIn.attemptLightweightAuthentication();
        account = attempt == null ? null : await attempt;
      }
      if (account == null) {
        _account = null;
        return null;
      }
      final auth = await account.authorizationClient.authorizationForScopes(
        _scopes,
      );
      if (auth == null) {
        _account = null;
        return null;
      }
      _account = account;
      return account.email;
    } catch (_) {
      _account = null;
      return null;
    }
  }

  /// Interactive sign-in; call only from an explicit user action button.
  Future<String?> signIn() async {
    await _ensureInit();
    if (!_googleSignIn.supportsAuthenticate()) {
      throw UnsupportedError('تسجيل الدخول بـ Google غير مدعوم على هذا الجهاز');
    }
    _account = await _googleSignIn.authenticate(scopeHint: _scopes);
    try {
      await getHeaders(promptIfNecessary: true);
    } catch (_) {
      _account = null;
      rethrow;
    }
    return _account?.email;
  }

  Future<void> signOut() async {
    await _ensureInit();
    await _googleSignIn.signOut();
    _account = null;
  }

  Future<Map<String, String>> getHeaders({
    required bool promptIfNecessary,
  }) async {
    final account = _account;
    if (account == null) throw StateError('يرجى تسجيل الدخول بحساب Google');
    final client = account.authorizationClient;
    final auth =
        await client.authorizationForScopes(_scopes) ??
        (promptIfNecessary ? await client.authorizeScopes(_scopes) : null);
    if (auth == null) throw StateError('لم يتم منح صلاحية Google Drive');
    return {'Authorization': 'Bearer ${auth.accessToken}'};
  }
}
