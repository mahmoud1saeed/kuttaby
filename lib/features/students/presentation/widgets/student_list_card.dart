import 'package:flutter/material.dart';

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
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Card(
      child: ListTile(
        minVerticalPadding: 12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: student.isActive
              ? scheme.primaryContainer
              : scheme.surfaceContainerHigh,
          child: Icon(
            Icons.person_rounded,
            color: student.isActive
                ? scheme.primary
                : scheme.onSurfaceVariant,
          ),
        ),
        title: Text(
          student.name,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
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
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            if (achievements.isNotEmpty) ...[
              const SizedBox(height: 6),
              AchievementBadgesWrap(achievements: achievements),
            ],
          ],
        ),
        trailing: Icon(
          Icons.chevron_left_rounded,
          color: scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
