import 'package:flutter/material.dart';

import '../../../../core/utils/month_year_helper.dart';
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

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final firstDate = DateTime(2020);
    final lastDate = DateTime(now.year + 5, 12, 31);
    final parsed = DateTime.tryParse(dateController.text.trim()) ?? now;
    final initial = parsed.isBefore(firstDate)
        ? firstDate
        : (parsed.isAfter(lastDate) ? lastDate : parsed);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: firstDate,
      lastDate: lastDate,
      helpText: 'اختر تاريخ المصروف',
      cancelText: 'إلغاء',
      confirmText: 'تأكيد',
    );
    if (picked != null) {
      dateController.text = MonthYearHelper.dateToIso(picked);
    }
  }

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
          isExpanded: true,
          borderRadius: BorderRadius.circular(16),
          dropdownColor: Theme.of(context).colorScheme.surfaceContainerHigh,
          elevation: 4,
          menuMaxHeight: 320,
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
          readOnly: true,
          onTap: () => _pickDate(context),
          decoration: const InputDecoration(
            labelText: 'التاريخ',
            suffixIcon: Icon(Icons.calendar_today_rounded, size: 20),
          ),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'التاريخ مطلوب' : null,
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
