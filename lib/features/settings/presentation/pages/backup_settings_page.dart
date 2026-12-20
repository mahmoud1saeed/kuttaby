import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/backup/backup_entry.dart';
import '../cubit/backup_cubit.dart';
import '../cubit/backup_state.dart';
import '../widgets/backup_actions_card.dart';
import '../widgets/backup_confirm_dialogs.dart';
import '../widgets/backup_status_card.dart';
import '../widgets/drive_backups_list_card.dart';

class BackupSettingsPage extends StatelessWidget {
  const BackupSettingsPage({super.key});

  Future<void> _restoreDrive(BuildContext context, BackupEntry entry) async {
    final label = BackupConfirmDialogs.formatTimestamp(entry.createdAt);
    final ok = await BackupConfirmDialogs.confirmRestore(
      context,
      sourceLabel: 'Google Drive - $label',
    );
    if (!ok || !context.mounted) return;
    await context.read<BackupCubit>().restoreFromDrive(entry.id);
  }

  Future<void> _importLocal(BuildContext context) async {
    final ok = await BackupConfirmDialogs.confirmRestore(
      context,
      sourceLabel: 'ملف محلي من الجهاز',
    );
    if (!ok || !context.mounted) return;
    await context.read<BackupCubit>().importLocalBackup();
  }

  Future<void> _handleAutoRestorePrompt(
    BuildContext context,
    BackupEntry candidate,
  ) async {
    final cubit = context.read<BackupCubit>();
    final ok = await BackupConfirmDialogs.promptAutoRestore(context, candidate);
    if (!context.mounted) return;
    if (ok) {
      await cubit.restoreFromDrive(candidate.id);
    } else {
      cubit.dismissAutoRestore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('النسخ الاحتياطي والاستعادة')),
      body: BlocConsumer<BackupCubit, BackupState>(
        listenWhen: (prev, curr) =>
            prev.errorMessage != curr.errorMessage ||
            prev.successMessage != curr.successMessage ||
            prev.autoRestoreCandidate != curr.autoRestoreCandidate,
        listener: (context, state) {
          final msg = state.errorMessage ?? state.successMessage;
          if (msg != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(msg),
                behavior: SnackBarBehavior.floating,
                duration: Duration(seconds: state.errorMessage != null ? 8 : 4),
              ),
            );
          }
          final candidate = state.autoRestoreCandidate;
          if (candidate != null) {
            _handleAutoRestorePrompt(context, candidate);
          }
        },
        builder: (context, state) {
          final cubit = context.read<BackupCubit>();
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (state.isBusy) ...[
                const LinearProgressIndicator(),
                const SizedBox(height: 12),
              ],
              if (state.errorMessage != null) ...[
                Card(
                  color: Theme.of(context).colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: SelectableText(
                      state.errorMessage!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              BackupStatusCard(
                state: state,
                onSignIn: cubit.signIn,
                onSignOut: cubit.signOut,
              ),
              const SizedBox(height: 12),
              BackupActionsCard(
                isBusy: state.isBusy,
                isSignedIn: state.isSignedIn,
                onBackupNow: cubit.backupNow,
                onExportLocal: cubit.exportLocalBackup,
                onImportLocal: () => _importLocal(context),
              ),
              if (state.isSignedIn) ...[
                const SizedBox(height: 12),
                DriveBackupsListCard(
                  backups: state.driveBackups,
                  isBusy: state.isBusy,
                  onRefresh: cubit.refreshDriveBackups,
                  onRestore: (entry) => _restoreDrive(context, entry),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
