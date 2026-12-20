import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class CanceledSessionBanner extends StatelessWidget {
  const CanceledSessionBanner({required this.onReopen, this.reason, super.key});

  final String? reason;
  final VoidCallback onReopen;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.secondaryLight,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.event_busy_rounded, color: AppColors.warning),
                const SizedBox(width: 8),
                Text(
                  'هذه الحصة ملغاة ولا تُحتسب في الغياب المتتالي',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
            if (reason != null && reason!.trim().isNotEmpty) ...[
              const SizedBox(height: 6),
              Text('السبب: $reason'),
            ],
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: onReopen,
              icon: const Icon(Icons.restore_rounded, size: 18),
              label: const Text('إعادة فتح الحصة لتسجيل الحضور'),
            ),
          ],
        ),
      ),
    );
  }
}
