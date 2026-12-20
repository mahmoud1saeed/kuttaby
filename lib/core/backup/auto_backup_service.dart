import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

import 'backup_preferences.dart';
import 'cloud_backup_datasource.dart';
import 'drive_backup_manager.dart';

class AutoBackupService {
  AutoBackupService({
    required this.manager,
    required this.cloudDatasource,
    required this.preferences,
    Connectivity? connectivity,
  }) : _connectivity = connectivity ?? Connectivity();

  final DriveBackupManager manager;
  final CloudBackupDatasource cloudDatasource;
  final BackupPreferences preferences;
  final Connectivity _connectivity;

  StreamSubscription<List<ConnectivityResult>>? _subscription;
  bool _isRunning = false;

  Future<void> start() async {
    _subscription?.cancel();
    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      if (_isOnline(results)) {
        unawaited(tryBackupIfPending());
      }
    });

    try {
      final initial = await _connectivity.checkConnectivity();
      if (_isOnline(initial)) {
        await cloudDatasource.initializeAndRestoreSession();
        await tryBackupIfPending();
      }
    } catch (_) {
      // Never block app startup if silent session check or connectivity fails.
    }
  }

  Future<bool> tryBackupIfPending() async {
    if (_isRunning) return false;
    if (!preferences.hasPendingBackup) return false;
    if (cloudDatasource.currentUserEmail == null) return false;

    _isRunning = true;
    try {
      final results = await _connectivity.checkConnectivity();
      if (!_isOnline(results)) return false;
      final uploadResult = await manager.uploadAndPrune();
      return uploadResult.isSuccess;
    } catch (_) {
      return false;
    } finally {
      _isRunning = false;
    }
  }

  static bool _isOnline(List<ConnectivityResult> results) {
    return results.any((r) => r != ConnectivityResult.none);
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
    _subscription = null;
  }
}
