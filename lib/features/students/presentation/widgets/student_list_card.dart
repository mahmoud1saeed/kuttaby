import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../achievements/domain/entities/student_achievement.dart';
import '../../../achievements/presentation/widgets/achievement_badges_wrap.dart';
import '../../domain/entities/student.dart';

class StudentListCard extends StatelessWidget {
  const StudentListCard({
    required this.student,
    required this.scheduleName,
    required this.onTap,
    this.achievements = const [],
    super.key,
  });

  final Student student;
  final String scheduleName;
  final VoidCallback onTap;
  final List<StudentAchievement> achievements;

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
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              [
                scheduleName,
                if (student.isActive && student.isMissingPlan) 'بدون باقة',
                if (student.phone?.isNotEmpty ?? false) student.phone!,
                if (!student.isActive) 'مؤرشف',
              ].join(' • '),
            ),
            if (achievements.isNotEmpty) ...[
              const SizedBox(height: 6),
              AchievementBadgesWrap(achievements: achievements),
            ],
          ],
        ),
        trailing: const Icon(Icons.chevron_left_rounded),
      ),
    );
  }
}
