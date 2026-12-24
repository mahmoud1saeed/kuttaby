import 'package:flutter/material.dart';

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
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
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
                            style: theme.textTheme.titleSmall?.copyWith(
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
                      style: TextStyle(
                        fontSize: 12,
                        color: scheme.onSurfaceVariant,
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
                      style: TextStyle(
                        fontSize: 12,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    if (p.status != PaymentStatus.exempt)
                      Text(
                        'المتبقي: ${CurrencyFormatter.format(p.remainingAmount)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: p.hasArrears
                              ? scheme.error
                              : scheme.onSurfaceVariant,
                          fontWeight: p.hasArrears
                              ? FontWeight.w700
                              : FontWeight.w500,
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
                    color: scheme.onSurfaceVariant,
                  ),
                  onPressed: onToggleExempt,
                ),
              if (p.hasArrears && onWhatsApp != null)
                IconButton(
                  tooltip: 'تذكير واتساب',
                  icon: Icon(Icons.chat_outlined, color: scheme.primary),
                  onPressed: onWhatsApp,
                ),
              if (p.hasArrears)
                IconButton(
                  tooltip: 'تسجيل دفعة',
                  icon: Icon(Icons.add_card_rounded, color: scheme.primary),
                  onPressed: onPay,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
