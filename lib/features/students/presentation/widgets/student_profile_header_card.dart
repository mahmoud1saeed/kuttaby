import 'package:flutter/material.dart';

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
    final scheme = theme.colorScheme;
    final subtitle = [
      profile.scheduleName,
      student.isActive ? student.feeLabelAr : 'مؤرشف',
      if (student.phone?.isNotEmpty ?? false) student.phone!,
    ].join(' • ');
    final pillStyle = FilledButton.styleFrom(
      backgroundColor: scheme.surfaceContainerHigh,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      minimumSize: const Size(0, 44),
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(horizontal: 12),
    );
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
                      ? scheme.primaryContainer
                      : scheme.surfaceContainerHigh,
                  child: Icon(
                    Icons.person_outline_rounded,
                    size: 28,
                    color: student.isActive
                        ? scheme.primary
                        : scheme.onSurfaceVariant,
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
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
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
            if (student.notes?.isNotEmpty ?? false) ...[
              const SizedBox(height: 8),
              Text(
                student.notes!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    style: pillStyle,
                    onPressed: onTransfer,
                    icon: Icon(
                      Icons.swap_horiz_rounded,
                      size: 18,
                      color: scheme.primary,
                    ),
                    label: const Text('نقل موعد'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.icon(
                    style: pillStyle,
                    onPressed: onToggleArchive,
                    icon: Icon(
                      student.isActive
                          ? Icons.archive_outlined
                          : Icons.unarchive_outlined,
                      size: 18,
                      color: scheme.primary,
                    ),
                    label: Text(student.isActive ? 'أرشفة' : 'استعادة'),
                  ),
                ),
                if (onWhatsApp != null) ...[
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    tooltip: 'رسالة واتساب',
                    style: IconButton.styleFrom(
                      backgroundColor: scheme.surfaceContainerHigh,
                      foregroundColor: scheme.primary,
                      minimumSize: const Size(44, 44),
                    ),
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
