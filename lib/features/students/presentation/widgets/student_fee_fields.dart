import 'package:flutter/material.dart';

import '../../../../core/utils/currency_formatter.dart';
import '../../../payment_plans/domain/entities/payment_plan.dart';
import '../../domain/entities/student_enums.dart';

class StudentFeeFields extends StatelessWidget {
  const StudentFeeFields({
    required this.plans,
    required this.feeType,
    required this.planId,
    required this.discountType,
    required this.customAmountController,
    required this.discountValueController,
    required this.onFeeTypeChanged,
    required this.onPlanChanged,
    required this.onDiscountTypeChanged,
    super.key,
  });

  final List<PaymentPlan> plans;
  final FeeType feeType;
  final int? planId;
  final DiscountType? discountType;
  final TextEditingController customAmountController;
  final TextEditingController discountValueController;
  final ValueChanged<FeeType> onFeeTypeChanged;
  final ValueChanged<int?> onPlanChanged;
  final ValueChanged<DiscountType?> onDiscountTypeChanged;

  @override
  Widget build(BuildContext context) {
    final hasValidPlan = plans.any((p) => p.id == planId);
    final menuBg = Theme.of(context).colorScheme.surfaceContainerHigh;
    final menuRadius = BorderRadius.circular(16);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<FeeType>(
          initialValue: feeType,
          isExpanded: true,
          borderRadius: menuRadius,
          dropdownColor: menuBg,
          elevation: 4,
          menuMaxHeight: 320,
          decoration: const InputDecoration(labelText: 'نظام الاشتراك'),
          items: FeeType.values
              .map((t) => DropdownMenuItem(value: t, child: Text(t.labelAr)))
              .toList(),
          onChanged: (v) {
            if (v != null) onFeeTypeChanged(v);
          },
        ),
        if (feeType == FeeType.plan) ...[
          const SizedBox(height: 12),
          DropdownButtonFormField<int?>(
            initialValue: hasValidPlan ? planId : null,
            isExpanded: true,
            borderRadius: menuRadius,
            dropdownColor: menuBg,
            elevation: 4,
            menuMaxHeight: 320,
            decoration: const InputDecoration(labelText: 'الباقة'),
            items: [
              const DropdownMenuItem<int?>(
                value: null,
                child: Text('بدون باقة'),
              ),
              ...plans.map(
                (p) => DropdownMenuItem<int?>(
                  value: p.id,
                  child: Text(
                    '${p.name} (${CurrencyFormatter.format(p.defaultAmount)})',
                  ),
                ),
              ),
            ],
            onChanged: onPlanChanged,
          ),
        ],
        if (feeType == FeeType.custom) ...[
          const SizedBox(height: 12),
          TextFormField(
            controller: customAmountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'المبلغ المخصص'),
          ),
        ],
        if (feeType != FeeType.exempt) ...[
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
                  menuMaxHeight: 320,
                  decoration: const InputDecoration(labelText: 'خصم إخوات'),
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
        ],
      ],
    );
  }
}
