import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../cubit/family_payments_cubit.dart';
import '../cubit/family_payments_state.dart';
import 'family_batch_history_list.dart';
import 'family_bulk_payment_sheet.dart';
import 'payment_status_badge.dart';

class FamilyPaymentsSection extends StatelessWidget {
  const FamilyPaymentsSection({required this.familyId, super.key});

  final int familyId;

  Future<void> _openBulk(
    BuildContext context,
    FamilyPaymentsState state,
  ) async {
    final cubit = context.read<FamilyPaymentsCubit>();
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => FamilyBulkPaymentSheet(
        bills: state.bills,
        onCommit: (allocations, notes) => cubit.commitBulk(
          familyId: familyId,
          allocations: allocations,
          notes: notes,
        ),
      ),
    );
  }

  Future<void> _confirmUndo(
    BuildContext context,
    String batchId,
    double total,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('التراجع عن الدفعة المجمعة'),
        content: Text(
          'سيتم حذف جميع قيود الدفعة (${CurrencyFormatter.format(total)}) وإعادة حساب أرصدة الإخوات.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('تراجع الآن'),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      await context.read<FamilyPaymentsCubit>().undoBatch(
        familyId: familyId,
        batchId: batchId,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FamilyPaymentsCubit, FamilyPaymentsState>(
      builder: (context, state) {
        final monthLabel = state.monthYear.isEmpty
            ? ''
            : MonthYearHelper.labelAr(state.monthYear);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'الحساب الشهري للعائلة ($monthLabel)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'المطلوب: ${CurrencyFormatter.format(state.totalDue)}',
                        ),
                        Text(
                          'المدفوع: ${CurrencyFormatter.format(state.totalPaid)}',
                        ),
                        Text(
                          'المتبقي: ${CurrencyFormatter.format(state.totalRemaining)}',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: state.totalRemaining > 0
                                ? AppColors.error
                                : AppColors.success,
                          ),
                        ),
                      ],
                    ),
                    if (state.totalRemaining > 0) ...[
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: () => _openBulk(context, state),
                        icon: const Icon(Icons.payments_rounded),
                        label: const Text('دفع عائلي مجمع'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            ...state.bills.map(
              (b) => Card(
                margin: const EdgeInsets.only(bottom: 6),
                child: ListTile(
                  dense: true,
                  title: Text(b.studentName),
                  subtitle: Text(
                    'المتبقي: ${CurrencyFormatter.format(b.payment.remainingAmount)}',
                  ),
                  trailing: PaymentStatusBadge(status: b.payment.status),
                ),
              ),
            ),
            FamilyBatchHistoryList(
              batches: state.batches,
              onUndoBatch: (batchId, total) =>
                  _confirmUndo(context, batchId, total),
            ),
          ],
        );
      },
    );
  }
}
