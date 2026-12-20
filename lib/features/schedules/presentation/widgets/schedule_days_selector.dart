import 'package:flutter/material.dart';

class ScheduleDaysSelector extends StatelessWidget {
  const ScheduleDaysSelector({
    required this.selectedDays,
    required this.onChanged,
    super.key,
  });

  static const List<String> weekDays = [
    'السبت',
    'الأحد',
    'الإثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
  ];

  final List<String> selectedDays;
  final ValueChanged<List<String>> onChanged;

  void _toggleDay(String day, bool selected) {
    final next = List<String>.from(selectedDays);
    if (selected) {
      if (!next.contains(day)) next.add(day);
    } else {
      next.remove(day);
    }
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: weekDays.map((day) {
        final isSelected = selectedDays.contains(day);
        return FilterChip(
          label: Text(day),
          selected: isSelected,
          onSelected: (selected) => _toggleDay(day, selected),
        );
      }).toList(),
    );
  }
}
