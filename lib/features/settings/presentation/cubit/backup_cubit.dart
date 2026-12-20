import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/backup/backup_preferences.dart';
import '../../../../core/backup/cloud_backup_datasource.dart';
import '../../../../core/backup/drive_backup_manager.dart';
import '../../../../core/backup/local_backup_service.dart';
import '../../../../core/errors/failures.dart';
import 'backup_state.dart';

class BackupCubit extends Cubit<BackupState> {
  BackupCubit({
    required this._driveManager,
    required this._localBackup,
    required this._preferences,
    required this._cloudDatasource,
  }) : super(const BackupState());

  final DriveBackupManager _driveManager;
  final LocalBackupService _localBackup;
  final BackupPreferences _preferences;
  final CloudBackupDatasource _cloudDatasource;

  Future<void> load() async {
    final email =
        _cloudDatasource.currentUserEmail ?? _preferences.googleAccountEmail;
    emit(
      state.copyWith(
        accountEmail: email,
        hasPendingBackup: _preferences.hasPendingBackup,
        lastBackupAt: _preferences.lastBackupAt,
        clearMessages: true,
      ),
    );
    if (_cloudDatasource.currentUserEmail != null) {
      await refreshDriveBackups();
    }
  }

  void _emitError(String message) =>
      emit(state.copyWith(isBusy: false, errorMessage: message));

  bool _hasFailed(Failure? f) {
    if (f == null) return false;
    _emitError(f.message);
    return true;
  }

  void _startBusy() => emit(state.copyWith(isBusy: true, clearMessages: true));

  void _emitBackupDone(String message) => emit(
    state.copyWith(
      isBusy: false,
      hasPendingBackup: _preferences.hasPendingBackup,
      lastBackupAt: _preferences.lastBackupAt,
      successMessage: message,
    ),
  );

  Future<void> signIn() async {
    _startBusy();
    final res = await _driveManager.signIn();
    if (_hasFailed(res.failureOrNull)) return;
    final email = res.dataOrNull;
    emit(
      state.copyWith(
        isBusy: false,
        accountEmail: email,
        clearAccount: email == null,
        successMessage: email == null ? null : 'تم ربط حساب Google بنجاح',
      ),
    );
    if (email == null) return;
    await refreshDriveBackups();
    final candidate =
        (await _driveManager.checkForAutoRestoreCandidate()).dataOrNull;
    if (candidate != null) {
      emit(state.copyWith(autoRestoreCandidate: candidate));
    }
  }

  Future<void> signOut() async {
    _startBusy();
    final res = await _driveManager.signOut();
    if (_hasFailed(res.failureOrNull)) return;
    emit(
      state.copyWith(
        isBusy: false,
        clearAccount: true,
        driveBackups: const [],
        clearAutoRestore: true,
        successMessage: 'تم فصل حساب Google',
      ),
    );
  }

  Future<void> refreshDriveBackups() async {
    final res = await _driveManager.listBackups();
    if (res.failureOrNull != null) {
      return emit(state.copyWith(errorMessage: res.failureOrNull!.message));
    }
    emit(state.copyWith(driveBackups: res.dataOrNull ?? const []));
  }

  Future<void> backupNow() async {
    _startBusy();
    final res = await _driveManager.uploadAndPrune();
    if (_hasFailed(res.failureOrNull)) return;
    _emitBackupDone('تم رفع النسخة الاحتياطية إلى Google Drive');
    await refreshDriveBackups();
  }

  Future<bool> restoreFromDrive(String fileId) async {
    emit(
      state.copyWith(isBusy: true, clearMessages: true, clearAutoRestore: true),
    );
    final res = await _driveManager.restoreFromDrive(fileId);
    return !_hasFailed(res.failureOrNull);
  }

  void dismissAutoRestore() => emit(state.copyWith(clearAutoRestore: true));

  Future<void> exportLocalBackup() async {
    _startBusy();
    final res = await _localBackup.exportAndShare();
    if (_hasFailed(res.failureOrNull)) return;
    emit(state.copyWith(isBusy: false));
  }

  Future<bool> importLocalBackup() async {
    _startBusy();
    final res = await _localBackup.importAndRestore();
    if (_hasFailed(res.failureOrNull)) return false;
    final restored = res.dataOrNull ?? false;
    if (!restored) emit(state.copyWith(isBusy: false));
    return restored;
  }
}
