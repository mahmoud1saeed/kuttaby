import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../schedules/domain/entities/schedule.dart';

class DashboardTodaySchedules extends StatelessWidget {
  const DashboardTodaySchedules({
    required this.schedules,
    required this.onTakeAttendance,
    super.key,
  });

  final List<Schedule> schedules;
  final ValueChanged<Schedule> onTakeAttendance;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('المواعيد النشطة', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        if (schedules.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'لا توجد مواعيد نشطة بعد. أضف أول موعد من الإعدادات.',
              ),
            ),
          )
        else
          ...schedules.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: AppColors.primaryLight,
                        child: Icon(
                          Icons.schedule_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.name,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                            Text(
                              '${s.startTime} - ${s.endTime} • ${s.days.join('، ')}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => onTakeAttendance(s),
                        icon: const Icon(Icons.fact_check_outlined, size: 18),
                        label: const Text('تسجيل الحضور'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
