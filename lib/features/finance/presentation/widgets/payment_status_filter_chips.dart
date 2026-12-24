import 'package:flutter/material.dart';

import '../../../payments/domain/entities/month_finance_overview.dart';
import '../../../payments/domain/entities/payment_status.dart';

class PaymentStatusFilterChips extends StatelessWidget {
  const PaymentStatusFilterChips({
    required this.selected,
    required this.overview,
    required this.onSelected,
    super.key,
  });

  final PaymentStatus? selected;
  final MonthFinanceOverview? overview;
  final ValueChanged<PaymentStatus?> onSelected;

  @override
  Widget build(BuildContext context) {
    final total = overview == null
        ? 0
        : overview!.fullCount +
              overview!.partialCount +
              overview!.unpaidCount +
              overview!.exemptCount;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              _chip('الكل ($total)', null),
              const SizedBox(width: 8),
              _chip(
                'غير مدفوع (${overview?.unpaidCount ?? 0})',
                PaymentStatus.unpaid,
              ),
              const SizedBox(width: 8),
              _chip(
                'جزئي (${overview?.partialCount ?? 0})',
                PaymentStatus.partial,
              ),
              const SizedBox(width: 8),
              _chip('مدفوع (${overview?.fullCount ?? 0})', PaymentStatus.full),
              const SizedBox(width: 8),
              _chip(
                'معفي (${overview?.exemptCount ?? 0})',
                PaymentStatus.exempt,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String label, PaymentStatus? value) {
    return ChoiceChip(
      label: Text(label),
      selected: selected == value,
      onSelected: (_) => onSelected(value),
    );
  }
}
