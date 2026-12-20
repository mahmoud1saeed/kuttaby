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
    this.cooldown = const Duration(seconds: 30),
    DateTime Function()? now,
  }) : _connectivity = connectivity ?? Connectivity(),
       _now = now ?? DateTime.now;

  final DriveBackupManager manager;
  final CloudBackupDatasource cloudDatasource;
  final BackupPreferences preferences;
  final Connectivity _connectivity;
  final Duration cooldown;
  final DateTime Function() _now;

  StreamSubscription<List<ConnectivityResult>>? _subscription;
  bool _isRunning = false;
  DateTime? _lastAttemptAt;

  bool get _hasSavedEmail {
    final email = preferences.googleAccountEmail;
    return email != null && email.trim().isNotEmpty;
  }

  Future<void> start() async {
    _subscription?.cancel();
    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      if (_isOnline(results)) {
        unawaited(tryBackupIfPending());
      }
    });

    if (!_hasSavedEmail) return;
    try {
      final initial = await _connectivity.checkConnectivity();
      if (_isOnline(initial)) {
        await tryBackupIfPending();
      }
    } catch (_) {
      // Never block app startup if silent session check or connectivity fails.
    }
  }

  Future<bool> tryBackupIfPending() async {
    if (_isRunning || !_hasSavedEmail || !preferences.hasPendingBackup) {
      return false;
    }

    _isRunning = true;
    try {
      final results = await _connectivity.checkConnectivity();
      if (!_isOnline(results)) return false;

      final currentTime = _now();
      final lastAttempt = _lastAttemptAt;
      if (lastAttempt != null &&
          currentTime.difference(lastAttempt) < cooldown) {
        return false;
      }
      _lastAttemptAt = currentTime;

      if (cloudDatasource.currentUserEmail == null) {
        final restored = await cloudDatasource.tryRestoreSilentSession();
        if (restored == null) return false;
      }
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
