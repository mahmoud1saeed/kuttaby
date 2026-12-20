import 'package:flutter/material.dart';

import '../../domain/entities/expense_category.dart';

class ExpenseFormFields extends StatelessWidget {
  const ExpenseFormFields({
    required this.titleController,
    required this.amountController,
    required this.dateController,
    required this.notesController,
    required this.category,
    required this.onCategoryChanged,
    super.key,
  });

  final TextEditingController titleController;
  final TextEditingController amountController;
  final TextEditingController dateController;
  final TextEditingController notesController;
  final ExpenseCategory category;
  final ValueChanged<ExpenseCategory> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: titleController,
          decoration: const InputDecoration(labelText: 'عنوان المصروف'),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'العنوان مطلوب' : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'القيمة'),
          validator: (v) {
            final val = double.tryParse(v?.trim() ?? '');
            return (val == null || val <= 0) ? 'أدخل مبلغًا صحيحًا' : null;
          },
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<ExpenseCategory>(
          initialValue: category,
          decoration: const InputDecoration(labelText: 'التصنيف'),
          items: ExpenseCategory.values
              .map((c) => DropdownMenuItem(value: c, child: Text(c.labelAr)))
              .toList(),
          onChanged: (v) {
            if (v != null) onCategoryChanged(v);
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: dateController,
          decoration: const InputDecoration(labelText: 'التاريخ (YYYY-MM-DD)'),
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
