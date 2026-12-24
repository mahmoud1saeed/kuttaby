import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/whatsapp_action_helper.dart';
import '../../../../core/utils/whatsapp_templates.dart';
import '../../domain/entities/absence_alert.dart';

class DashboardAbsenceAlertsCard extends StatelessWidget {
  const DashboardAbsenceAlertsCard({
    required this.alerts,
    required this.onStudentTap,
    super.key,
  });

  final List<AbsenceAlert> alerts;
  final ValueChanged<int> onStudentTap;

  @override
  Widget build(BuildContext context) {
    if (alerts.isEmpty) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final successColor = isDark ? AppColors.darkSuccess : AppColors.success;
    return Card(
      color: scheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: scheme.error),
                const SizedBox(width: 8),
                Text(
                  'تنبيهات الغياب المتتالي (${alerts.length})',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: scheme.error),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (final alert in alerts)
              ListTile(
                contentPadding: EdgeInsets.zero,
                onTap: () => onStudentTap(alert.studentId),
                title: Text(alert.studentName),
                subtitle: Text(
                  '${alert.scheduleName} • غاب ${alert.consecutiveAbsences} حصص متتالية (آخرها ${alert.lastAbsentDate})',
                ),
                trailing: IconButton(
                  tooltip: 'متابعة عبر واتساب',
                  icon: Icon(Icons.chat_outlined, color: successColor),
                  onPressed: () => WhatsAppActionHelper.sendTemplatedMessage(
                    context: context,
                    phone: alert.phone,
                    templateType: WhatsAppTemplateType.absenceNotice,
                    studentName: alert.studentName,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
