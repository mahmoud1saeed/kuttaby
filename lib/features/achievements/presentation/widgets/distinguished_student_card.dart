import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/distinguished_student.dart';
import 'achievement_badges_wrap.dart';

class DistinguishedStudentCard extends StatelessWidget {
  const DistinguishedStudentCard({
    required this.student,
    required this.onTap,
    super.key,
  });

  final DistinguishedStudent student;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final latestDate = student.achievements.isEmpty
        ? null
        : student.achievements.first.achievedDate;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.secondaryLight,
                    child: const Icon(
                      Icons.workspace_premium_rounded,
                      color: AppColors.secondary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          student.studentName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          [
                            student.scheduleName,
                            ?latestDate,
                            if (!student.isActive) 'مؤرشف',
                          ].join(' • '),
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_left_rounded),
                ],
              ),
              const SizedBox(height: 10),
              AchievementBadgesWrap(
                achievements: student.achievements,
                compact: false,
                maxVisible: 6,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
