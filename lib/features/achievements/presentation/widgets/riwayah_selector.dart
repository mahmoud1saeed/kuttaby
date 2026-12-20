import 'package:flutter/material.dart';

import '../../domain/entities/riwayah_presets.dart';

class RiwayahSelector extends StatelessWidget {
  const RiwayahSelector({
    required this.selectedPreset,
    required this.customController,
    required this.onPresetSelected,
    super.key,
  });

  final String? selectedPreset;
  final TextEditingController customController;
  final ValueChanged<String?> onPresetSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'الرواية (اختيارية)',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: RiwayahPresets.all.map((riwayah) {
            final selected = selectedPreset == riwayah;
            return ChoiceChip(
              label: Text(riwayah),
              selected: selected,
              onSelected: (isSelected) =>
                  onPresetSelected(isSelected ? riwayah : null),
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: customController,
          decoration: const InputDecoration(
            labelText: 'أو أدخل رواية مخصصة',
            hintText: 'مثال: البزي عن ابن كثير',
          ),
          onChanged: (value) {
            if (value.trim().isNotEmpty && selectedPreset != null) {
              onPresetSelected(null);
            }
          },
        ),
      ],
    );
  }
}
