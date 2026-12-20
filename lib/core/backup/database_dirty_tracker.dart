import 'dart:async';

import '../database/app_database.dart';
import 'backup_preferences.dart';

class DatabaseDirtyTracker {
  DatabaseDirtyTracker(this._preferences);

  final BackupPreferences _preferences;
  StreamSubscription<Object?>? _subscription;
  bool _paused = false;

  void attach(AppDatabase db) {
    _subscription?.cancel();
    _subscription = db.tableUpdates().listen((updates) {
      if (_paused || updates.isEmpty) return;
      _preferences.setHasPendingBackup(true);
    });
  }

  void pause() => _paused = true;

  void resume() => _paused = false;

  Future<void> dispose() async {
    await _subscription?.cancel();
    _subscription = null;
  }
}
