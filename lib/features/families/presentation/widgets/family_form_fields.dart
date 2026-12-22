import 'package:flutter/material.dart';

import '../../../students/domain/entities/student_enums.dart';

class FamilyFormFields extends StatelessWidget {
  const FamilyFormFields({
    required this.nameController,
    required this.phoneController,
    required this.altPhoneController,
    required this.relationController,
    required this.notesController,
    required this.discountType,
    required this.discountValueController,
    required this.onDiscountTypeChanged,
    super.key,
  });

  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController altPhoneController;
  final TextEditingController relationController;
  final TextEditingController notesController;
  final DiscountType? discountType;
  final TextEditingController discountValueController;
  final ValueChanged<DiscountType?> onDiscountTypeChanged;

  @override
  Widget build(BuildContext context) {
    final menuBg = Theme.of(context).colorScheme.surfaceContainerHigh;
    final menuRadius = BorderRadius.circular(16);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: nameController,
          decoration: const InputDecoration(labelText: 'اسم ولي الأمر'),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'الاسم مطلوب' : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(labelText: 'رقم الهاتف'),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'رقم الهاتف مطلوب' : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: altPhoneController,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(labelText: 'هاتف بديل (اختياري)'),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: relationController,
          decoration: const InputDecoration(labelText: 'صلة القرابة (اختياري)'),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<DiscountType?>(
                initialValue: discountType,
                isExpanded: true,
                borderRadius: menuRadius,
                dropdownColor: menuBg,
                elevation: 4,
                decoration: const InputDecoration(
                  labelText: 'خصم الإخوات على العائلة',
                ),
                items: const [
                  DropdownMenuItem<DiscountType?>(
                    value: null,
                    child: Text('بدون خصم'),
                  ),
                  DropdownMenuItem<DiscountType?>(
                    value: DiscountType.fixed,
                    child: Text('مبلغ ثابت'),
                  ),
                  DropdownMenuItem<DiscountType?>(
                    value: DiscountType.percent,
                    child: Text('نسبة %'),
                  ),
                ],
                onChanged: onDiscountTypeChanged,
              ),
            ),
            if (discountType != null) ...[
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  controller: discountValueController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: discountType == DiscountType.percent
                        ? 'النسبة (%)'
                        : 'قيمة الخصم',
                  ),
                ),
              ),
            ],
          ],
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
