import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/entities/bulk_payment_allocation.dart';

class FamilyBulkAllocationRow extends StatelessWidget {
  const FamilyBulkAllocationRow({
    required this.allocation,
    required this.controller,
    required this.onChanged,
    super.key,
  });

  final BulkPaymentAllocation allocation;
  final TextEditingController controller;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  allocation.studentName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  'المتبقي: ${CurrencyFormatter.format(allocation.remainingBefore)}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 110,
            child: TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                isDense: true,
                labelText: 'المبلغ',
              ),
              onChanged: (raw) => onChanged(double.tryParse(raw.trim()) ?? 0),
            ),
          ),
        ],
      ),
    );
  }
}
