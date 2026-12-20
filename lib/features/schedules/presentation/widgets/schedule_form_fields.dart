import 'package:flutter/material.dart';

import '../../domain/entities/schedule_category.dart';
import 'schedule_days_selector.dart';

class ScheduleFormFields extends StatelessWidget {
  const ScheduleFormFields({
    required this.nameController,
    required this.startController,
    required this.endController,
    required this.descriptionController,
    required this.category,
    required this.days,
    required this.onCategoryChanged,
    required this.onDaysChanged,
    super.key,
  });

  final TextEditingController nameController;
  final TextEditingController startController;
  final TextEditingController endController;
  final TextEditingController descriptionController;
  final ScheduleCategory category;
  final List<String> days;
  final ValueChanged<ScheduleCategory> onCategoryChanged;
  final ValueChanged<List<String>> onDaysChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: nameController,
          decoration: const InputDecoration(labelText: 'اسم الموعد'),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'اسم الموعد مطلوب' : null,
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<ScheduleCategory>(
          initialValue: category,
          decoration: const InputDecoration(labelText: 'الفئة'),
          items: ScheduleCategory.values
              .map((c) => DropdownMenuItem(value: c, child: Text(c.labelAr)))
              .toList(),
          onChanged: (v) {
            if (v != null) onCategoryChanged(v);
          },
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: startController,
                decoration: const InputDecoration(labelText: 'من'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                controller: endController,
                decoration: const InputDecoration(labelText: 'إلى'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text('الأيام'),
        const SizedBox(height: 8),
        ScheduleDaysSelector(selectedDays: days, onChanged: onDaysChanged),
        const SizedBox(height: 12),
        TextFormField(
          controller: descriptionController,
          decoration: const InputDecoration(labelText: 'وصف (اختياري)'),
          maxLines: 2,
        ),
      ],
    );
  }
}
