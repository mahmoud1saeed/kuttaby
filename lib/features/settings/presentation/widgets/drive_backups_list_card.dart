import 'package:flutter/material.dart';

import '../../../../core/backup/backup_entry.dart';
import '../../../../core/theme/app_colors.dart';
import 'backup_confirm_dialogs.dart';

class DriveBackupsListCard extends StatelessWidget {
  const DriveBackupsListCard({
    required this.backups,
    required this.isBusy,
    required this.onRestore,
    required this.onRefresh,
    super.key,
  });

  final List<BackupEntry> backups;
  final bool isBusy;
  final ValueChanged<BackupEntry> onRestore;
  final VoidCallback onRefresh;

  String _formatSize(int? bytes) {
    if (bytes == null || bytes <= 0) return '';
    final kb = bytes / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(1)} ك.ب';
    return '${(kb / 1024).toStringAsFixed(2)} م.ب';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'النسخ المحفوظة على Google Drive (آخر 3 نسخ)',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton(
                  tooltip: 'تحديث القائمة',
                  onPressed: isBusy ? null : onRefresh,
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ],
            ),
            if (backups.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'لا توجد نسخ محفوظة بعد.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              )
            else
              for (final entry in backups)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.history_rounded),
                  title: Text(
                    BackupConfirmDialogs.formatTimestamp(entry.createdAt),
                  ),
                  subtitle: Text(
                    [
                      entry.name,
                      _formatSize(entry.sizeBytes),
                    ].where((s) => s.isNotEmpty).join(' • '),
                    style: const TextStyle(fontSize: 12),
                  ),
                  trailing: TextButton(
                    onPressed: isBusy ? null : () => onRestore(entry),
                    child: const Text('استعادة'),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
