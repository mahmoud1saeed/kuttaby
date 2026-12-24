import 'package:flutter/material.dart';

import '../../../achievements/domain/entities/achievement_type.dart';

class StudentAchievementFilterChips extends StatelessWidget {
  const StudentAchievementFilterChips({
    required this.selectedType,
    required this.onSelected,
    super.key,
  });

  final AchievementType? selectedType;
  final ValueChanged<AchievementType?> onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                label: const Text('الكل'),
                selected: selectedType == null,
                onSelected: (_) => onSelected(null),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text(AchievementType.khatmah.filterLabelAr),
                selected: selectedType == AchievementType.khatmah,
                onSelected: (_) => onSelected(AchievementType.khatmah),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text(AchievementType.ijazah.filterLabelAr),
                selected: selectedType == AchievementType.ijazah,
                onSelected: (_) => onSelected(AchievementType.ijazah),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
