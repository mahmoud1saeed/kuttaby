import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class DashboardSummaryRow extends StatelessWidget {
  const DashboardSummaryRow({
    required this.activeStudentsCount,
    required this.familiesCount,
    required this.schedulesCount,
    super.key,
  });

  final int activeStudentsCount;
  final int familiesCount;
  final int schedulesCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _MetricTile(
            label: 'الطلاب',
            value: activeStudentsCount.toString(),
            icon: Icons.groups_rounded,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _MetricTile(
            label: 'العائلات',
            value: familiesCount.toString(),
            icon: Icons.family_restroom_rounded,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _MetricTile(
            label: 'المواعيد',
            value: schedulesCount.toString(),
            icon: Icons.schedule_rounded,
          ),
        ),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(height: 6),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
