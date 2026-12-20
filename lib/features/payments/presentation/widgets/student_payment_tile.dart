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
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Row(
          children: [
            Text(MonthYearHelper.labelAr(p.monthYear)),
            const SizedBox(width: 8),
            PaymentStatusBadge(status: p.status),
          ],
        ),
        subtitle: Text(
          p.discountAmount > 0
              ? 'المطلوب: ${CurrencyFormatter.format(p.requiredAmount)} (بعد خصم ${CurrencyFormatter.format(p.discountAmount)}) • المدفوع: ${CurrencyFormatter.format(p.paidAmount)}'
              : 'المطلوب: ${CurrencyFormatter.format(p.requiredAmount)} • المدفوع: ${CurrencyFormatter.format(p.paidAmount)}',
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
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
      ),
    );
  }
}
