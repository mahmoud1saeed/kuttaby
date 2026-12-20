import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/schedule.dart';

class ScheduleCard extends StatelessWidget {
  const ScheduleCard({
    required this.schedule,
    required this.onEdit,
    required this.onToggleActive,
    super.key,
  });

  final Schedule schedule;
  final VoidCallback onEdit;
  final VoidCallback onToggleActive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    schedule.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: schedule.isActive
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
                Chip(
                  label: Text(
                    schedule.isActive ? schedule.category.labelAr : 'موقوف',
                    style: const TextStyle(fontSize: 12),
                  ),
                  backgroundColor: schedule.isActive
                      ? AppColors.primaryLight
                      : AppColors.surfaceMuted,
                  side: BorderSide.none,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${schedule.startTime} - ${schedule.endTime}',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: schedule.days
                  .map(
                    (day) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(day, style: const TextStyle(fontSize: 12)),
                    ),
                  )
                  .toList(),
            ),
            if (schedule.description?.isNotEmpty ?? false) ...[
              const SizedBox(height: 8),
              Text(
                schedule.description!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: const Text('تعديل'),
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: onToggleActive,
                  icon: Icon(
                    schedule.isActive
                        ? Icons.pause_circle_outline
                        : Icons.play_circle_outline,
                    size: 18,
                    color: schedule.isActive
                        ? AppColors.warning
                        : AppColors.success,
                  ),
                  label: Text(schedule.isActive ? 'إيقاف' : 'تفعيل'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
