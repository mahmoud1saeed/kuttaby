import 'package:flutter/material.dart';

class ProgressLevelChips extends StatelessWidget {
  const ProgressLevelChips({
    required this.label,
    required this.levels,
    required this.selectedLevel,
    required this.onChanged,
    super.key,
  });

  final String label;
  final List<String> levels;
  final String? selectedLevel;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final level in levels)
              ChoiceChip(
                label: Text(level),
                selected: selectedLevel == level,
                onSelected: (selected) => onChanged(selected ? level : null),
              ),
          ],
        ),
      ],
    );
  }
}
