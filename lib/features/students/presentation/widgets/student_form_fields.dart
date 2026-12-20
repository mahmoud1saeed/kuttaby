import 'package:flutter/material.dart';

import '../../../families/domain/entities/family_with_members.dart';
import '../../../payment_plans/domain/entities/payment_plan.dart';
import '../../../schedules/domain/entities/schedule.dart';
import '../../domain/entities/student_enums.dart';
import 'student_fee_fields.dart';

class StudentFormFields extends StatelessWidget {
  const StudentFormFields({
    required this.nameController,
    required this.phoneController,
    required this.customAmountController,
    required this.discountValueController,
    required this.notesController,
    required this.joinDateController,
    required this.onPickJoinDate,
    required this.schedules,
    required this.families,
    required this.plans,
    required this.scheduleId,
    required this.familyId,
    required this.planId,
    required this.feeType,
    required this.discountType,
    required this.onScheduleChanged,
    required this.onFamilyChanged,
    required this.onPlanChanged,
    required this.onFeeTypeChanged,
    required this.onDiscountTypeChanged,
    super.key,
  });

  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController customAmountController;
  final TextEditingController discountValueController;
  final TextEditingController notesController;
  final TextEditingController joinDateController;
  final VoidCallback onPickJoinDate;
  final List<Schedule> schedules;
  final List<FamilyWithMembers> families;
  final List<PaymentPlan> plans;
  final int? scheduleId;
  final int? familyId;
  final int? planId;
  final FeeType feeType;
  final DiscountType? discountType;
  final ValueChanged<int?> onScheduleChanged;
  final ValueChanged<int?> onFamilyChanged;
  final ValueChanged<int?> onPlanChanged;
  final ValueChanged<FeeType> onFeeTypeChanged;
  final ValueChanged<DiscountType?> onDiscountTypeChanged;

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
        DropdownButtonFormField<int?>(
          initialValue: schedules.any((s) => s.id == scheduleId)
              ? scheduleId
              : null,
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
        StudentFeeFields(
          plans: plans,
          feeType: feeType,
          planId: planId,
          discountType: discountType,
          customAmountController: customAmountController,
          discountValueController: discountValueController,
          onFeeTypeChanged: onFeeTypeChanged,
          onPlanChanged: onPlanChanged,
          onDiscountTypeChanged: onDiscountTypeChanged,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: joinDateController,
          readOnly: true,
          onTap: onPickJoinDate,
          decoration: const InputDecoration(
            labelText: 'تاريخ الانضمام',
            suffixIcon: Icon(Icons.calendar_today_outlined),
          ),
        ),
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
