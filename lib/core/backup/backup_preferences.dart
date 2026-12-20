abstract class BackupPreferences {
  bool get hasPendingBackup;

  Future<void> setHasPendingBackup(bool value);

  DateTime? get lastBackupAt;

  Future<void> setLastBackupAt(DateTime timestamp);

  String? get googleAccountEmail;

  Future<void> setGoogleAccountEmail(String? email);
}
