import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../../domain/entities/monthly_payment.dart';
import '../../domain/entities/payment_status.dart';
import '../cubit/student_payments_cubit.dart';
import '../cubit/student_payments_state.dart';
import 'payment_status_badge.dart';
import 'record_payment_dialog.dart';

class StudentPaymentsSection extends StatelessWidget {
  const StudentPaymentsSection({
    required this.studentId,
    required this.studentName,
    required this.isPermanentExempt,
    super.key,
  });

  final int studentId;
  final String studentName;
  final bool isPermanentExempt;

  Future<void> _pay(BuildContext context, MonthlyPayment p) async {
    final res = await showDialog<({double amount, String? notes})>(
      context: context,
      builder: (_) => RecordPaymentDialog(
        studentName: studentName,
        suggestedAmount: p.remainingAmount,
      ),
    );
    if (res == null || !context.mounted) return;
    final err = await context.read<StudentPaymentsCubit>().recordPayment(
      studentId: studentId,
      monthlyPaymentId: p.id,
      amount: res.amount,
      notes: res.notes,
    );
    if (err != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }
  }

  Future<void> _toggleExempt(BuildContext context, MonthlyPayment p) async {
    final err = await context.read<StudentPaymentsCubit>().toggleMonthExempt(
      studentId: studentId,
      monthlyPaymentId: p.id,
      exempt: p.status != PaymentStatus.exempt,
    );
    if (err != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudentPaymentsCubit, StudentPaymentsState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'سجل المدفوعات الشهرية',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (state.status == StudentPaymentsStatus.initial ||
                state.status == StudentPaymentsStatus.loading)
              const Center(child: CircularProgressIndicator())
            else if (state.status == StudentPaymentsStatus.error)
              Card(
                child: ListTile(
                  title: Text(state.errorMessage ?? 'تعذر تحميل سجل المدفوعات'),
                  trailing: TextButton(
                    onPressed: () => context
                        .read<StudentPaymentsCubit>()
                        .loadStudentPayments(studentId),
                    child: const Text('إعادة المحاولة'),
                  ),
                ),
              )
            else if (state.payments.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(14),
                  child: Text('لا توجد فواتير مسجلة لهذا الطالب بعد.'),
                ),
              )
            else
              ...state.payments.map(
                (p) => Card(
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
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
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
                            onPressed: () => _toggleExempt(context, p),
                          ),
                        if (p.hasArrears)
                          IconButton(
                            tooltip: 'تسجيل دفعة',
                            icon: const Icon(
                              Icons.add_card_rounded,
                              color: AppColors.primary,
                            ),
                            onPressed: () => _pay(context, p),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
