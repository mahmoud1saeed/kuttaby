import 'package:flutter/material.dart';

import '../../../../core/utils/time_formatter.dart';
import '../../domain/entities/schedule_category.dart';
import 'schedule_days_selector.dart';
import 'schedule_time_picker_field.dart';

class ScheduleFormFields extends StatelessWidget {
  const ScheduleFormFields({
    required this.nameController,
    required this.startTime,
    required this.endTime,
    required this.descriptionController,
    required this.category,
    required this.days,
    required this.onCategoryChanged,
    required this.onStartTimeChanged,
    required this.onEndTimeChanged,
    required this.onDaysChanged,
    super.key,
  });

  final TextEditingController nameController;
  final String startTime;
  final String endTime;
  final TextEditingController descriptionController;
  final ScheduleCategory category;
  final List<String> days;
  final ValueChanged<ScheduleCategory> onCategoryChanged;
  final ValueChanged<String> onStartTimeChanged;
  final ValueChanged<String> onEndTimeChanged;
  final ValueChanged<List<String>> onDaysChanged;

  Future<void> _pickTime(
    BuildContext context, {
    required String current,
    required TimeOfDay fallback,
    required ValueChanged<String> onChanged,
  }) async {
    final parsed = TimeFormatter.parse(current);
    final initial = parsed != null
        ? TimeOfDay(hour: parsed.$1, minute: parsed.$2)
        : fallback;
    final picked = await showTimePicker(
      context: context,
      initialTime: initial,
      helpText: 'اختر الوقت',
      cancelText: 'إلغاء',
      confirmText: 'تأكيد',
    );
    if (picked != null) {
      onChanged(TimeFormatter.to24Hour(picked.hour, picked.minute));
    }
  }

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
          isExpanded: true,
          borderRadius: BorderRadius.circular(16),
          dropdownColor: Theme.of(context).colorScheme.surfaceContainerHigh,
          elevation: 4,
          menuMaxHeight: 320,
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
              child: ScheduleTimePickerField(
                label: 'من',
                value: TimeFormatter.formatArabic(startTime),
                onTap: () => _pickTime(
                  context,
                  current: startTime,
                  fallback: const TimeOfDay(hour: 16, minute: 0),
                  onChanged: onStartTimeChanged,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ScheduleTimePickerField(
                label: 'إلى',
                value: TimeFormatter.formatArabic(endTime),
                onTap: () => _pickTime(
                  context,
                  current: endTime,
                  fallback: const TimeOfDay(hour: 18, minute: 0),
                  onChanged: onEndTimeChanged,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text('الأيام', style: Theme.of(context).textTheme.titleSmall),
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
