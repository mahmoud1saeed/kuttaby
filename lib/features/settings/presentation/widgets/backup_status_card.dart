import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../cubit/backup_state.dart';
import 'backup_confirm_dialogs.dart';

class BackupStatusCard extends StatelessWidget {
  const BackupStatusCard({
    required this.state,
    required this.onSignIn,
    required this.onSignOut,
    super.key,
  });

  final BackupState state;
  final VoidCallback onSignIn;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final lastBackup = state.lastBackupAt == null
        ? 'لم يتم النسخ بعد'
        : BackupConfirmDialogs.formatTimestamp(state.lastBackupAt!);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  state.isSignedIn
                      ? Icons.cloud_done_rounded
                      : Icons.cloud_off_rounded,
                  color: state.isSignedIn
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    state.isSignedIn
                        ? state.accountEmail!
                        : 'غير متصل بحساب Google',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                TextButton(
                  onPressed: state.isBusy
                      ? null
                      : (state.isSignedIn ? onSignOut : onSignIn),
                  child: Text(state.isSignedIn ? 'فصل الحساب' : 'ربط الحساب'),
                ),
              ],
            ),
            const Divider(height: 20),
            Text('آخر نسخة سحابية: $lastBackup'),
            const SizedBox(height: 6),
            Text(
              state.hasPendingBackup
                  ? 'توجد تغييرات غير مرفوعة (ستُرفع تلقائياً عند توفر الإنترنت)'
                  : 'جميع البيانات محدّثة',
              style: TextStyle(
                color: state.hasPendingBackup
                    ? AppColors.warning
                    : AppColors.success,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
