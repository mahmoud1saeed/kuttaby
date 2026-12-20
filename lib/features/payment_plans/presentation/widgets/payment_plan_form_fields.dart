import 'package:flutter/material.dart';

class PaymentPlanFormFields extends StatelessWidget {
  const PaymentPlanFormFields({
    required this.nameController,
    required this.amountController,
    required this.daysController,
    required this.descriptionController,
    super.key,
  });

  final TextEditingController nameController;
  final TextEditingController amountController;
  final TextEditingController daysController;
  final TextEditingController descriptionController;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: nameController,
          decoration: const InputDecoration(labelText: 'اسم الباقة'),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'اسم الباقة مطلوب' : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'القيمة الشهرية'),
          validator: (v) {
            final parsed = double.tryParse(v?.trim() ?? '');
            return (parsed == null || parsed < 0) ? 'أدخل مبلغًا صحيحًا' : null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: daysController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'عدد الأيام بالأسبوع (اختياري)',
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: descriptionController,
          maxLines: 2,
          decoration: const InputDecoration(labelText: 'وصف (اختياري)'),
        ),
      ],
    );
  }
}
