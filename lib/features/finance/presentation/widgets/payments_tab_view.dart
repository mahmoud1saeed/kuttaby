import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/whatsapp_action_helper.dart';
import '../../../../core/utils/whatsapp_templates.dart';
import '../../../payments/domain/entities/monthly_payment_summary.dart';
import '../../../payments/domain/entities/payment_status.dart';
import '../../../payments/presentation/widgets/record_payment_dialog.dart';
import '../cubit/finance_cubit.dart';
import '../cubit/finance_state.dart';
import 'monthly_payment_card.dart';
import 'payment_status_filter_chips.dart';
import 'payment_transactions_sheet.dart';
import 'unassigned_plan_students_banner.dart';

class PaymentsTabView extends StatelessWidget {
  const PaymentsTabView({required this.state, super.key});

  final FinanceState state;

  Future<void> _pay(BuildContext context, MonthlyPaymentSummary s) async {
    final res = await showDialog<({double amount, String? notes})>(
      context: context,
      builder: (_) => RecordPaymentDialog(
        studentName: s.studentName,
        suggestedAmount: s.payment.remainingAmount,
      ),
    );
    if (res == null || !context.mounted) return;
    final err = await context.read<FinanceCubit>().recordPayment(
      monthlyPaymentId: s.payment.id,
      amount: res.amount,
      notes: res.notes,
    );
    if (err != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }
  }

  Future<void> _showDetails(
    BuildContext context,
    MonthlyPaymentSummary s,
  ) async {
    final cubit = context.read<FinanceCubit>();
    await showModalBottomSheet<void>(
      context: context,
      builder: (_) => PaymentTransactionsSheet(
        summary: s,
        onDeleteTransaction: (id) async {
          await cubit.deleteTransaction(id);
        },
        onUndoBatch: (batchId) async {
          await cubit.undoBatch(batchId);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = state.filteredPayments;
    return Column(
      children: [
        PaymentStatusFilterChips(
          selected: state.statusFilter,
          overview: state.overview,
          onSelected: context.read<FinanceCubit>().setStatusFilter,
        ),
        if (state.unassignedStudents.isNotEmpty)
          UnassignedPlanStudentsBanner(students: state.unassignedStudents),
        const SizedBox(height: 6),
        Expanded(
          child: items.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'لا توجد فواتير مطابقة للتصفية الحالية.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final s = items[index];
                    return MonthlyPaymentCard(
                      summary: s,
                      onPay: () => _pay(context, s),
                      onToggleExempt: () =>
                          context.read<FinanceCubit>().toggleMonthExempt(
                            monthlyPaymentId: s.payment.id,
                            exempt: s.payment.status != PaymentStatus.exempt,
                          ),
                      onWhatsApp: (s.parentPhone?.trim().isNotEmpty ?? false)
                          ? () => WhatsAppActionHelper.sendTemplatedMessage(
                              context: context,
                              phone: s.parentPhone,
                              templateType:
                                  WhatsAppTemplateType.paymentReminder,
                              studentName: s.studentName,
                              remainingAmount: s.payment.remainingAmount,
                              monthYear: s.payment.monthYear,
                            )
                          : null,
                      onTap: () => _showDetails(context, s),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
