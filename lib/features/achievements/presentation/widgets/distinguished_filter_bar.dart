import 'package:flutter/material.dart';

import '../../domain/entities/achievement_type.dart';

class DistinguishedFilterBar extends StatelessWidget {
  const DistinguishedFilterBar({
    required this.selectedType,
    required this.selectedRiwayah,
    required this.availableRiwayahs,
    required this.onTypeChanged,
    required this.onRiwayahChanged,
    super.key,
  });

  final AchievementType? selectedType;
  final String? selectedRiwayah;
  final List<String> availableRiwayahs;
  final ValueChanged<AchievementType?> onTypeChanged;
  final ValueChanged<String?> onRiwayahChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                ChoiceChip(
                  label: const Text('الكل'),
                  selected: selectedType == null,
                  onSelected: (_) => onTypeChanged(null),
                ),
                const SizedBox(width: 8),
                ...AchievementType.values.map(
                  (type) => Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: Text(type.filterLabelAr),
                      selected: selectedType == type,
                      onSelected: (_) => onTypeChanged(type),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                FilterChip(
                  label: const Text('كل الروايات'),
                  selected: selectedRiwayah == null,
                  onSelected: (_) => onRiwayahChanged(null),
                ),
                const SizedBox(width: 8),
                ...availableRiwayahs.map(
                  (riwayah) => Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: FilterChip(
                      label: Text(riwayah),
                      selected: selectedRiwayah == riwayah,
                      onSelected: (selected) =>
                          onRiwayahChanged(selected ? riwayah : null),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
