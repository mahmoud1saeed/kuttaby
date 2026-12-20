import 'package:flutter/material.dart';

class DashboardQuickActions extends StatelessWidget {
  const DashboardQuickActions({
    required this.onOpenStudents,
    required this.onOpenSchedules,
    super.key,
  });

  final VoidCallback onOpenStudents;
  final VoidCallback onOpenSchedules;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: onOpenStudents,
            icon: const Icon(Icons.person_add_alt_1_rounded),
            label: const Text('الطلاب والعائلات'),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onOpenSchedules,
            icon: const Icon(Icons.schedule_rounded),
            label: const Text('المواعيد'),
          ),
        ),
      ],
    );
  }
}
