import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/monthly_payment.dart';
import '../../domain/entities/payment_status.dart';
import '../cubit/student_payments_cubit.dart';
import '../cubit/student_payments_state.dart';
import 'add_past_month_bill_dialog.dart';
import 'record_payment_dialog.dart';
import 'student_payment_tile.dart';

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

  Future<void> _addPastMonth(BuildContext context) async {
    final monthYear = await showDialog<String>(
      context: context,
      builder: (_) => const AddPastMonthBillDialog(),
    );
    if (monthYear == null || !context.mounted) return;
    final err = await context.read<StudentPaymentsCubit>().addPastMonthBill(
      studentId: studentId,
      monthYear: monthYear,
    );
    if (err != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<StudentPaymentsCubit, StudentPaymentsState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (state.status == StudentPaymentsStatus.initial ||
                state.status == StudentPaymentsStatus.loading)
              const Padding(
                padding: EdgeInsets.all(20),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (state.status == StudentPaymentsStatus.error)
              ListTile(
                title: Text(state.errorMessage ?? 'تعذر تحميل سجل المدفوعات'),
                trailing: TextButton(
                  onPressed: () => context
                      .read<StudentPaymentsCubit>()
                      .loadStudentPayments(studentId),
                  child: const Text('إعادة المحاولة'),
                ),
              )
            else if (state.payments.isEmpty)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'لا توجد فواتير مسجلة لهذا الطالب بعد.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              )
            else
              for (var i = 0; i < state.payments.length; i++) ...[
                if (i > 0) const Divider(height: 1),
                StudentPaymentTile(
                  payment: state.payments[i],
                  isPermanentExempt: isPermanentExempt,
                  onToggleExempt: () =>
                      _toggleExempt(context, state.payments[i]),
                  onPay: () => _pay(context, state.payments[i]),
                ),
              ],
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Center(
                child: TextButton.icon(
                  onPressed: () => _addPastMonth(context),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('إضافة شهر سابق'),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
