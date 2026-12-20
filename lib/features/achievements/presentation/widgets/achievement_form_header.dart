import 'package:flutter/material.dart';

import '../../../../core/utils/month_year_helper.dart';
import '../../domain/entities/achievement_type.dart';

class AchievementFormHeader extends StatelessWidget {
  const AchievementFormHeader({
    required this.isEditing,
    required this.selectedDate,
    required this.selectedType,
    required this.onPickDate,
    required this.onTypeChanged,
    super.key,
  });

  final bool isEditing;
  final DateTime selectedDate;
  final AchievementType selectedType;
  final VoidCallback onPickDate;
  final ValueChanged<AchievementType> onTypeChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              isEditing ? 'تعديل الإنجاز' : 'إضافة ختمة أو إجازة',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: onPickDate,
              icon: const Icon(Icons.calendar_today_outlined, size: 16),
              label: Text(MonthYearHelper.dateToIso(selectedDate)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SegmentedButton<AchievementType>(
          segments: AchievementType.values
              .map(
                (type) => ButtonSegment<AchievementType>(
                  value: type,
                  label: Text(type.labelAr),
                  icon: Icon(
                    type == AchievementType.ijazah
                        ? Icons.workspace_premium_rounded
                        : Icons.menu_book_rounded,
                  ),
                ),
              )
              .toList(),
          selected: {selectedType},
          onSelectionChanged: (set) => onTypeChanged(set.first),
        ),
      ],
    );
  }
}
