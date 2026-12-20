import 'package:flutter/material.dart';

import '../../../families/domain/entities/family_with_members.dart';
import '../../../schedules/domain/entities/schedule.dart';

class StudentAssignmentFields extends StatelessWidget {
  const StudentAssignmentFields({
    required this.schedules,
    required this.families,
    required this.scheduleId,
    required this.familyId,
    required this.onScheduleChanged,
    required this.onFamilyChanged,
    super.key,
  });

  final List<Schedule> schedules;
  final List<FamilyWithMembers> families;
  final int? scheduleId;
  final int? familyId;
  final ValueChanged<int?> onScheduleChanged;
  final ValueChanged<int?> onFamilyChanged;

  @override
  Widget build(BuildContext context) {
    final menuBg = Theme.of(context).colorScheme.surfaceContainerHigh;
    final menuRadius = BorderRadius.circular(16);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<int?>(
          initialValue: schedules.any((s) => s.id == scheduleId)
              ? scheduleId
              : null,
          isExpanded: true,
          borderRadius: menuRadius,
          dropdownColor: menuBg,
          elevation: 4,
          menuMaxHeight: 320,
          decoration: const InputDecoration(labelText: 'الموعد (اختياري)'),
          items: [
            const DropdownMenuItem<int?>(
              value: null,
              child: Text('بدون ميعاد'),
            ),
            ...schedules.map(
              (s) => DropdownMenuItem<int?>(value: s.id, child: Text(s.name)),
            ),
          ],
          onChanged: onScheduleChanged,
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<int?>(
          initialValue: families.any((f) => f.family.id == familyId)
              ? familyId
              : null,
          isExpanded: true,
          borderRadius: menuRadius,
          dropdownColor: menuBg,
          elevation: 4,
          menuMaxHeight: 320,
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
      ],
    );
  }
}
