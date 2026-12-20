import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../payments/domain/entities/monthly_payment_summary.dart';
import '../../../payments/domain/entities/payment_status.dart';
import '../../../payments/presentation/widgets/payment_status_badge.dart';

class MonthlyPaymentCard extends StatelessWidget {
  const MonthlyPaymentCard({
    required this.summary,
    required this.onPay,
    required this.onToggleExempt,
    required this.onTap,
    this.onWhatsApp,
    super.key,
  });

  final MonthlyPaymentSummary summary;
  final VoidCallback onPay;
  final VoidCallback onToggleExempt;
  final VoidCallback onTap;
  final VoidCallback? onWhatsApp;

  @override
  Widget build(BuildContext context) {
    final p = summary.payment;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            summary.studentName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        PaymentStatusBadge(status: p.status),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      summary.scheduleName,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      p.discountAmount > 0
                          ? 'المطلوب ${CurrencyFormatter.format(p.requiredAmount)} (خصم ${CurrencyFormatter.format(p.discountAmount)}) • مدفوع ${CurrencyFormatter.format(p.paidAmount)}'
                          : 'المطلوب ${CurrencyFormatter.format(p.requiredAmount)} • مدفوع ${CurrencyFormatter.format(p.paidAmount)}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    if (p.hasArrears)
                      Text(
                        'متبقي: ${CurrencyFormatter.format(p.remainingAmount)}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.error,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                  ],
                ),
              ),
              if (!summary.isPermanentExempt && p.paidAmount <= 0)
                IconButton(
                  tooltip: p.status == PaymentStatus.exempt
                      ? 'إلغاء إعفاء الشهر'
                      : 'إعفاء الشهر',
                  icon: Icon(
                    p.status == PaymentStatus.exempt
                        ? Icons.undo_rounded
                        : Icons.money_off_outlined,
                  ),
                  onPressed: onToggleExempt,
                ),
              if (p.hasArrears && onWhatsApp != null)
                IconButton(
                  tooltip: 'تذكير واتساب',
                  icon: const Icon(
                    Icons.chat_outlined,
                    color: AppColors.primary,
                  ),
                  onPressed: onWhatsApp,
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
      ),
    );
  }
}
