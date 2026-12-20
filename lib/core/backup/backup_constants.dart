import 'package:path/path.dart' as p;

abstract final class BackupConstants {
  static const String filePrefix = 'kuttaby_backup_';
  static const String fileExtension = '.sqlite';
  static const String localFileExtension = '.kuttaby';
  static const Set<String> allowedLocalExtensions = {
    localFileExtension,
    fileExtension,
  };
  static const String driveAppDataScope =
      'https://www.googleapis.com/auth/drive.appdata';
  static const String driveAppDataSpace = 'appDataFolder';
  static const String mimeType = 'application/vnd.sqlite3';
  static const int maxRetainedDriveBackups = 3;

  /// Optional Web OAuth Client ID for Android Credential Manager (google_sign_in 7.x).
  /// Supply via `--dart-define=GOOGLE_SERVER_CLIENT_ID=...` or set directly here.
  static const String googleServerClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
  );

  static String formatFileName(DateTime timestamp) {
    final local = timestamp.toLocal();
    final y = local.year.toString().padLeft(4, '0');
    final m = local.month.toString().padLeft(2, '0');
    final d = local.day.toString().padLeft(2, '0');
    final h = local.hour.toString().padLeft(2, '0');
    final min = local.minute.toString().padLeft(2, '0');
    final s = local.second.toString().padLeft(2, '0');
    return '$filePrefix$y$m${d}_$h$min$s$fileExtension';
  }

  static String formatLocalFileName(DateTime timestamp) {
    final local = timestamp.toLocal();
    final y = local.year.toString().padLeft(4, '0');
    final m = local.month.toString().padLeft(2, '0');
    final d = local.day.toString().padLeft(2, '0');
    return '$filePrefix$y-$m-$d$localFileExtension';
  }

  static bool isAllowedLocalExtension(String filePath) {
    final ext = p.extension(filePath).toLowerCase();
    return allowedLocalExtensions.contains(ext);
  }
}
