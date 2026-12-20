import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../achievements/domain/entities/student_achievement.dart';
import '../../../achievements/presentation/widgets/achievement_badges_wrap.dart';
import '../../domain/entities/student_profile.dart';

class StudentProfileHeaderCard extends StatelessWidget {
  const StudentProfileHeaderCard({
    required this.profile,
    required this.onTransfer,
    required this.onToggleArchive,
    this.achievements = const [],
    this.onWhatsApp,
    super.key,
  });

  final StudentProfile profile;
  final VoidCallback onTransfer;
  final VoidCallback onToggleArchive;
  final List<StudentAchievement> achievements;
  final VoidCallback? onWhatsApp;

  @override
  Widget build(BuildContext context) {
    final student = profile.student;
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: student.isActive
                      ? AppColors.primaryLight
                      : AppColors.surfaceMuted,
                  child: Icon(
                    Icons.person_rounded,
                    size: 28,
                    color: student.isActive
                        ? AppColors.primary
                        : AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student.name,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        student.isActive
                            ? '${profile.scheduleName} • ${student.feeType.labelAr}'
                            : '${profile.scheduleName} • مؤرشف',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (achievements.isNotEmpty) ...[
              const SizedBox(height: 12),
              AchievementBadgesWrap(
                achievements: achievements,
                compact: false,
                maxVisible: 6,
              ),
            ],
            if (student.phone?.isNotEmpty ?? false) ...[
              const SizedBox(height: 12),
              Text('الهاتف: ${student.phone}'),
            ],
            if (student.notes?.isNotEmpty ?? false) ...[
              const SizedBox(height: 6),
              Text(
                student.notes!,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
            ],
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onTransfer,
                    icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                    label: const Text('نقل موعد'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onToggleArchive,
                    icon: Icon(
                      student.isActive
                          ? Icons.archive_outlined
                          : Icons.unarchive_outlined,
                      size: 18,
                    ),
                    label: Text(student.isActive ? 'أرشفة' : 'استعادة'),
                  ),
                ),
                if (onWhatsApp != null) ...[
                  const SizedBox(width: 8),
                  IconButton.outlined(
                    tooltip: 'رسالة واتساب',
                    onPressed: onWhatsApp,
                    icon: const Icon(Icons.chat_outlined, size: 18),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
