import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';

class FamilyBulkSummaryFooter extends StatelessWidget {
  const FamilyBulkSummaryFooter({
    required this.allocatedSum,
    required this.notesController,
    required this.saving,
    required this.onSubmit,
    this.error,
    super.key,
  });

  final double allocatedSum;
  final TextEditingController notesController;
  final bool saving;
  final String? error;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(height: 20),
        Text(
          'إجمالي التوزيع: ${CurrencyFormatter.format(allocatedSum)}',
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: notesController,
          decoration: const InputDecoration(labelText: 'ملاحظة (اختياري)'),
        ),
        if (error != null) ...[
          const SizedBox(height: 8),
          Text(error!, style: const TextStyle(color: AppColors.error)),
        ],
        const SizedBox(height: 14),
        FilledButton(
          onPressed: saving ? null : onSubmit,
          child: const Text('تأكيد الدفع المجمع'),
        ),
      ],
    );
  }
}
