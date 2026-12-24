import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../../domain/entities/monthly_payment.dart';
import '../../domain/entities/payment_status.dart';
import 'payment_status_badge.dart';

class StudentPaymentTile extends StatelessWidget {
  const StudentPaymentTile({
    required this.payment,
    required this.isPermanentExempt,
    required this.onToggleExempt,
    required this.onPay,
    super.key,
  });

  final MonthlyPayment payment;
  final bool isPermanentExempt;
  final VoidCallback onToggleExempt;
  final VoidCallback onPay;

  @override
  Widget build(BuildContext context) {
    final p = payment;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  MonthYearHelper.labelAr(p.monthYear),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  [
                    'المطلوب: ${CurrencyFormatter.format(p.baseAmount)}',
                    if (p.discountAmount > 0)
                      'الخصم: ${CurrencyFormatter.format(p.discountAmount)}',
                    'المدفوع: ${CurrencyFormatter.format(p.paidAmount)}',
                  ].join(' • '),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                if (p.status != PaymentStatus.exempt) ...[
                  const SizedBox(height: 2),
                  Text(
                    'المتبقي: ${CurrencyFormatter.format(p.remainingAmount)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: p.hasArrears
                          ? scheme.error
                          : scheme.onSurfaceVariant,
                      fontWeight: p.hasArrears
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              PaymentStatusBadge(status: p.status),
              if (!isPermanentExempt && p.paidAmount <= 0)
                IconButton(
                  tooltip: p.status == PaymentStatus.exempt
                      ? 'إلغاء إعفاء الشهر'
                      : 'إعفاء هذا الشهر فقط',
                  icon: Icon(
                    p.status == PaymentStatus.exempt
                        ? Icons.undo_rounded
                        : Icons.money_off_outlined,
                  ),
                  onPressed: onToggleExempt,
                ),
              if (p.hasArrears)
                IconButton(
                  tooltip: 'تسجيل دفعة',
                  icon: const Icon(
                    Icons.add_card_rounded,
                    color: AppColors.primary,
                  ),
                  onPressed: onPay,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
