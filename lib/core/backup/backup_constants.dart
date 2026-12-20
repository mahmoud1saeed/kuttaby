abstract final class BackupConstants {
  static const String filePrefix = 'kuttaby_backup_';
  static const String fileExtension = '.sqlite';
  static const String driveAppDataScope =
      'https://www.googleapis.com/auth/drive.appdata';
  static const String driveAppDataSpace = 'appDataFolder';
  static const String mimeType = 'application/vnd.sqlite3';
  static const int maxRetainedDriveBackups = 3;

  static String formatFileName(DateTime timestamp) {
    final utc = timestamp.toLocal();
    final y = utc.year.toString().padLeft(4, '0');
    final m = utc.month.toString().padLeft(2, '0');
    final d = utc.day.toString().padLeft(2, '0');
    final h = utc.hour.toString().padLeft(2, '0');
    final min = utc.minute.toString().padLeft(2, '0');
    final s = utc.second.toString().padLeft(2, '0');
    return '$filePrefix$y$m${d}_$h$min$s$fileExtension';
  }
}
