import 'package:flutter/material.dart';

import 'progress_level_chips.dart';

class ProgressLevelSelectors extends StatelessWidget {
  const ProgressLevelSelectors({
    required this.levels,
    required this.memorization,
    required this.tajweed,
    required this.reading,
    required this.behavior,
    required this.onMemorizationChanged,
    required this.onTajweedChanged,
    required this.onReadingChanged,
    required this.onBehaviorChanged,
    super.key,
  });

  final List<String> levels;
  final String? memorization;
  final String? tajweed;
  final String? reading;
  final String? behavior;
  final ValueChanged<String?> onMemorizationChanged;
  final ValueChanged<String?> onTajweedChanged;
  final ValueChanged<String?> onReadingChanged;
  final ValueChanged<String?> onBehaviorChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProgressLevelChips(
          label: 'الحفظ',
          levels: levels,
          selectedLevel: memorization,
          onChanged: onMemorizationChanged,
        ),
        const SizedBox(height: 10),
        ProgressLevelChips(
          label: 'التجويد',
          levels: levels,
          selectedLevel: tajweed,
          onChanged: onTajweedChanged,
        ),
        const SizedBox(height: 10),
        ProgressLevelChips(
          label: 'القراءة',
          levels: levels,
          selectedLevel: reading,
          onChanged: onReadingChanged,
        ),
        const SizedBox(height: 10),
        ProgressLevelChips(
          label: 'السلوك',
          levels: levels,
          selectedLevel: behavior,
          onChanged: onBehaviorChanged,
        ),
      ],
    );
  }
}
