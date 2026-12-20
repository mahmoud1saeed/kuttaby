import 'package:flutter/material.dart';

class BackupActionsCard extends StatelessWidget {
  const BackupActionsCard({
    required this.isBusy,
    required this.isSignedIn,
    required this.onBackupNow,
    required this.onExportLocal,
    required this.onImportLocal,
    super.key,
  });

  final bool isBusy;
  final bool isSignedIn;
  final VoidCallback onBackupNow;
  final VoidCallback onExportLocal;
  final VoidCallback onImportLocal;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.icon(
              onPressed: (isBusy || !isSignedIn) ? null : onBackupNow,
              icon: const Icon(Icons.cloud_upload_outlined),
              label: const Text('نسخ احتياطي الآن'),
            ),
            const SizedBox(height: 12),
            const Text(
              'نسخ احتياطي محلي (بدون إنترنت)',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: isBusy ? null : onExportLocal,
                    icon: const Icon(Icons.ios_share_rounded, size: 18),
                    label: const Text('تصدير ومشاركة'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: isBusy ? null : onImportLocal,
                    icon: const Icon(Icons.file_open_outlined, size: 18),
                    label: const Text('استيراد ملف'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
