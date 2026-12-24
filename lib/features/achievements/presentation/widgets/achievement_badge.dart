import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/achievement_type.dart';
import '../../domain/entities/student_achievement.dart';

class AchievementBadge extends StatelessWidget {
  const AchievementBadge({
    required this.achievement,
    this.compact = false,
    super.key,
  });

  final StudentAchievement achievement;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isIjazah = achievement.type == AchievementType.ijazah;
    final background = isDark
        ? (isIjazah
              ? AppColors.darkSecondaryContainer
              : AppColors.darkPrimaryContainer)
        : (isIjazah ? AppColors.secondaryLight : AppColors.primaryLight);
    final foreground = isDark
        ? (isIjazah ? AppColors.darkSecondary : AppColors.darkPrimary)
        : (isIjazah ? AppColors.secondary : AppColors.primary);
    final icon = isIjazah
        ? Icons.workspace_premium_rounded
        : Icons.menu_book_rounded;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: compact ? 13 : 15, color: foreground),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              achievement.badgeText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: foreground,
                fontSize: compact ? 11.5 : 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
