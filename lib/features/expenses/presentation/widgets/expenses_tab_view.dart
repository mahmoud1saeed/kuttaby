import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/expense.dart';
import '../cubit/expenses_cubit.dart';
import '../cubit/expenses_state.dart';
import 'expense_card.dart';
import 'expense_form_sheet.dart';

class ExpensesTabView extends StatelessWidget {
  const ExpensesTabView({
    required this.monthYear,
    required this.onDataChanged,
    super.key,
  });

  final String monthYear;
  final VoidCallback onDataChanged;

  Future<void> _openForm(BuildContext context, [Expense? existing]) async {
    final cubit = context.read<ExpensesCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ExpenseFormSheet(
        defaultMonthYear: monthYear,
        initialExpense: existing,
        onSubmit:
            ({
              required title,
              required amount,
              required category,
              required date,
              notes,
            }) async {
              final err = existing == null
                  ? await cubit.createExpense(
                      title: title,
                      amount: amount,
                      category: category,
                      date: date,
                      notes: notes,
                    )
                  : await cubit.updateExpense(
                      existing.copyWith(
                        title: title,
                        amount: amount,
                        category: category,
                        date: date,
                        notes: notes,
                        clearNotes: notes == null || notes.trim().isEmpty,
                      ),
                    );
              if (err == null) onDataChanged();
              return err;
            },
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, Expense expense) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('حذف المصروف'),
        content: Text('هل تريد حذف "${expense.title}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogCtx).colorScheme.error,
              foregroundColor: Theme.of(dialogCtx).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      final err = await context.read<ExpensesCubit>().deleteExpense(expense.id);
      if (err == null) onDataChanged();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpensesCubit, ExpensesState>(
      builder: (context, state) {
        if (state.status == ExpensesStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.status == ExpensesStatus.error) {
          return Center(child: Text(state.errorMessage ?? 'حدث خطأ'));
        }
        if (state.expenses.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'لا توجد مصروفات مسجلة لهذا الشهر.',
                textAlign: TextAlign.center,
              ),
            ),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
          itemCount: state.expenses.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final expense = state.expenses[index];
            return ExpenseCard(
              expense: expense,
              onEdit: () => _openForm(context, expense),
              onDelete: () => _confirmDelete(context, expense),
            );
          },
        );
      },
    );
  }
}
