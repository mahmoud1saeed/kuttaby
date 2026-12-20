import 'package:equatable/equatable.dart';

import '../../../../core/backup/backup_entry.dart';

class BackupState extends Equatable {
  const BackupState({
    this.isBusy = false,
    this.accountEmail,
    this.hasPendingBackup = false,
    this.lastBackupAt,
    this.driveBackups = const [],
    this.autoRestoreCandidate,
    this.errorMessage,
    this.successMessage,
  });

  final bool isBusy;
  final String? accountEmail;
  final bool hasPendingBackup;
  final DateTime? lastBackupAt;
  final List<BackupEntry> driveBackups;
  final BackupEntry? autoRestoreCandidate;
  final String? errorMessage;
  final String? successMessage;

  bool get isSignedIn => accountEmail != null && accountEmail!.isNotEmpty;

  BackupState copyWith({
    bool? isBusy,
    String? accountEmail,
    bool clearAccount = false,
    bool? hasPendingBackup,
    DateTime? lastBackupAt,
    List<BackupEntry>? driveBackups,
    BackupEntry? autoRestoreCandidate,
    bool clearAutoRestore = false,
    String? errorMessage,
    String? successMessage,
    bool clearMessages = false,
  }) => BackupState(
    isBusy: isBusy ?? this.isBusy,
    accountEmail: clearAccount ? null : (accountEmail ?? this.accountEmail),
    hasPendingBackup: hasPendingBackup ?? this.hasPendingBackup,
    lastBackupAt: lastBackupAt ?? this.lastBackupAt,
    driveBackups: driveBackups ?? this.driveBackups,
    autoRestoreCandidate: clearAutoRestore
        ? null
        : (autoRestoreCandidate ?? this.autoRestoreCandidate),
    errorMessage: clearMessages ? null : errorMessage,
    successMessage: clearMessages ? null : successMessage,
  );

  @override
  List<Object?> get props => [
    isBusy,
    accountEmail,
    hasPendingBackup,
    lastBackupAt,
    driveBackups,
    autoRestoreCandidate,
    errorMessage,
    successMessage,
  ];
}
