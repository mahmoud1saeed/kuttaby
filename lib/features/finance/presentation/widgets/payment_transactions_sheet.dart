import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../../../payments/domain/entities/monthly_payment_summary.dart';

class PaymentTransactionsSheet extends StatelessWidget {
  const PaymentTransactionsSheet({
    required this.summary,
    required this.onDeleteTransaction,
    required this.onUndoBatch,
    super.key,
  });

  final MonthlyPaymentSummary summary;
  final Future<void> Function(int transactionId) onDeleteTransaction;
  final Future<void> Function(String batchId) onUndoBatch;

  @override
  Widget build(BuildContext context) {
    final txns = summary.transactions;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'تفاصيل دفعات ${summary.studentName}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          if (txns.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                'لا توجد دفعات مسجلة لهذا الشهر بعد.',
                textAlign: TextAlign.center,
              ),
            )
          else
            ...txns.map(
              (t) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  t.isBulk ? Icons.groups_rounded : Icons.payments_outlined,
                  color: AppColors.primary,
                ),
                title: Text(CurrencyFormatter.format(t.amount)),
                subtitle: Text(
                  '${MonthYearHelper.dateToIso(t.paidAt)}${t.notes == null ? '' : ' • ${t.notes}'}',
                ),
                trailing: t.isBulk
                    ? TextButton.icon(
                        onPressed: () async {
                          Navigator.of(context).pop();
                          await onUndoBatch(t.batchId!);
                        },
                        icon: const Icon(Icons.undo_rounded, size: 18),
                        label: const Text('تراجع دفعة مجمعة'),
                      )
                    : IconButton(
                        tooltip: 'حذف الدفعة',
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: AppColors.error,
                        ),
                        onPressed: () async {
                          Navigator.of(context).pop();
                          await onDeleteTransaction(t.id);
                        },
                      ),
              ),
            ),
        ],
      ),
    );
  }
}
