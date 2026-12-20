import 'package:flutter/material.dart';

import '../../domain/entities/student_achievement.dart';
import 'achievement_badge.dart';

class AchievementBadgesWrap extends StatelessWidget {
  const AchievementBadgesWrap({
    required this.achievements,
    this.compact = true,
    this.maxVisible = 3,
    super.key,
  });

  final List<StudentAchievement> achievements;
  final bool compact;
  final int maxVisible;

  @override
  Widget build(BuildContext context) {
    if (achievements.isEmpty) return const SizedBox.shrink();

    final seen = <String>{};
    final unique = <StudentAchievement>[];
    for (final item in achievements) {
      if (seen.add(item.badgeText)) unique.add(item);
    }

    final visible = unique.take(maxVisible).toList();
    final extra = unique.length - visible.length;

    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        ...visible.map(
          (item) => AchievementBadge(achievement: item, compact: compact),
        ),
        if (extra > 0)
          Chip(
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            label: Text('+$extra', style: const TextStyle(fontSize: 11)),
            padding: const EdgeInsets.symmetric(horizontal: 2),
          ),
      ],
    );
  }
}
