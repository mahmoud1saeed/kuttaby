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
    return Card(
      color: AppColors.errorLight,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.warning_amber_rounded, color: AppColors.error),
                const SizedBox(width: 8),
                Text(
                  'تنبيهات الغياب المتتالي (${alerts.length})',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: AppColors.error),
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
                  icon: const Icon(
                    Icons.chat_outlined,
                    color: AppColors.success,
                  ),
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
