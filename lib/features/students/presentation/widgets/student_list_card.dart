import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/student.dart';

class StudentListCard extends StatelessWidget {
  const StudentListCard({
    required this.student,
    required this.scheduleName,
    required this.onTap,
    super.key,
  });

  final Student student;
  final String scheduleName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        minVerticalPadding: 12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: student.isActive
              ? AppColors.primaryLight
              : AppColors.surfaceMuted,
          child: Icon(
            Icons.person_rounded,
            color: student.isActive
                ? AppColors.primary
                : AppColors.textSecondary,
          ),
        ),
        title: Text(
          student.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          [
            scheduleName,
            if (student.phone?.isNotEmpty ?? false) student.phone!,
            if (!student.isActive) 'مؤرشف',
          ].join(' • '),
        ),
        trailing: const Icon(Icons.chevron_left_rounded),
      ),
    );
  }
}
