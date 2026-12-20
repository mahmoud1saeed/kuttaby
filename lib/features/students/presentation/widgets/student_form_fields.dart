import 'package:flutter/material.dart';

import '../../../families/domain/entities/family_with_members.dart';
import '../../../schedules/domain/entities/schedule.dart';
import '../../domain/entities/student_enums.dart';

class StudentFormFields extends StatelessWidget {
  const StudentFormFields({
    required this.nameController,
    required this.phoneController,
    required this.customAmountController,
    required this.notesController,
    required this.schedules,
    required this.families,
    required this.scheduleId,
    required this.familyId,
    required this.feeType,
    required this.onScheduleChanged,
    required this.onFamilyChanged,
    required this.onFeeTypeChanged,
    super.key,
  });

  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController customAmountController;
  final TextEditingController notesController;
  final List<Schedule> schedules;
  final List<FamilyWithMembers> families;
  final int? scheduleId;
  final int? familyId;
  final FeeType feeType;
  final ValueChanged<int?> onScheduleChanged;
  final ValueChanged<int?> onFamilyChanged;
  final ValueChanged<FeeType> onFeeTypeChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: nameController,
          decoration: const InputDecoration(labelText: 'اسم الطالب'),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'اسم الطالب مطلوب' : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(labelText: 'رقم الهاتف (اختياري)'),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<int>(
          initialValue: scheduleId,
          decoration: const InputDecoration(labelText: 'الموعد'),
          items: schedules
              .map((s) => DropdownMenuItem(value: s.id, child: Text(s.name)))
              .toList(),
          onChanged: onScheduleChanged,
          validator: (v) => v == null ? 'اختر الموعد' : null,
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<int?>(
          initialValue: familyId,
          decoration: const InputDecoration(labelText: 'العائلة (اختياري)'),
          items: [
            const DropdownMenuItem<int?>(
              value: null,
              child: Text('بدون عائلة'),
            ),
            ...families.map(
              (f) => DropdownMenuItem<int?>(
                value: f.family.id,
                child: Text(f.family.parentName),
              ),
            ),
          ],
          onChanged: onFamilyChanged,
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<FeeType>(
          initialValue: feeType,
          decoration: const InputDecoration(labelText: 'نظام الاشتراك'),
          items: FeeType.values
              .map((t) => DropdownMenuItem(value: t, child: Text(t.labelAr)))
              .toList(),
          onChanged: (v) {
            if (v != null) onFeeTypeChanged(v);
          },
        ),
        if (feeType == FeeType.custom) ...[
          const SizedBox(height: 12),
          TextFormField(
            controller: customAmountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'المبلغ المخصص'),
          ),
        ],
        const SizedBox(height: 12),
        TextFormField(
          controller: notesController,
          maxLines: 2,
          decoration: const InputDecoration(labelText: 'ملاحظات (اختياري)'),
        ),
      ],
    );
  }
}
