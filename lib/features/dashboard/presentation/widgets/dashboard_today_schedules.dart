import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../schedules/domain/entities/schedule.dart';

class DashboardTodaySchedules extends StatelessWidget {
  const DashboardTodaySchedules({required this.schedules, super.key});

  final List<Schedule> schedules;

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
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.primaryLight,
                    child: Icon(
                      Icons.schedule_rounded,
                      color: AppColors.primary,
                    ),
                  ),
                  title: Text(s.name),
                  subtitle: Text(
                    '${s.startTime} - ${s.endTime} • ${s.days.join('، ')}',
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
