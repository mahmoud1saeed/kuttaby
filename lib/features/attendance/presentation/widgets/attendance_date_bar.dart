import 'package:flutter/material.dart';

class AttendanceDateBar extends StatelessWidget {
  const AttendanceDateBar({
    required this.date,
    required this.isCanceled,
    required this.onPickDate,
    this.onOpenPastSessions,
    required this.onCancelOrReopen,
    super.key,
  });

  final String date;
  final bool isCanceled;
  final VoidCallback onPickDate;
  final VoidCallback? onOpenPastSessions;
  final VoidCallback onCancelOrReopen;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: [
            TextButton.icon(
              onPressed: onPickDate,
              icon: const Icon(Icons.calendar_today_outlined, size: 18),
              label: Text(date),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (onOpenPastSessions != null)
                  TextButton.icon(
                    onPressed: onOpenPastSessions,
                    icon: const Icon(Icons.history_rounded, size: 18),
                    label: const Text('السجل'),
                  ),
                TextButton.icon(
                  onPressed: onCancelOrReopen,
                  icon: Icon(
                    isCanceled
                        ? Icons.restore_rounded
                        : Icons.event_busy_outlined,
                    size: 18,
                  ),
                  label: Text(isCanceled ? 'إعادة فتح' : 'إلغاء الحصة'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
