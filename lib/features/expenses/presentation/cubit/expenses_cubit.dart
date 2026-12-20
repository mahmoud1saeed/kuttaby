import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/expense.dart';
import '../../domain/entities/expense_category.dart';
import '../../domain/usecases/create_expense_usecase.dart';
import '../../domain/usecases/delete_expense_usecase.dart';
import '../../domain/usecases/get_expenses_by_month_usecase.dart';
import '../../domain/usecases/update_expense_usecase.dart';
import 'expenses_state.dart';

class ExpensesCubit extends Cubit<ExpensesState> {
  ExpensesCubit({
    required this._getExpenses,
    required this._createExpense,
    required this._updateExpense,
    required this._deleteExpense,
  }) : super(const ExpensesState());

  final GetExpensesByMonthUseCase _getExpenses;
  final CreateExpenseUseCase _createExpense;
  final UpdateExpenseUseCase _updateExpense;
  final DeleteExpenseUseCase _deleteExpense;

  Future<void> loadMonth(String monthYear) async {
    emit(
      state.copyWith(
        status: ExpensesStatus.loading,
        monthYear: monthYear,
        clearError: true,
      ),
    );
    final result = await _getExpenses(monthYear);
    result.fold(
      onSuccess: (items) =>
          emit(state.copyWith(status: ExpensesStatus.loaded, expenses: items)),
      onFailure: (failure) => emit(
        state.copyWith(
          status: ExpensesStatus.error,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<String?> createExpense({
    required String title,
    required double amount,
    required ExpenseCategory category,
    required String date,
    String? notes,
  }) async {
    final result = await _createExpense(
      title: title,
      amount: amount,
      category: category,
      date: date,
      notes: notes,
    );
    return result.fold(
      onSuccess: (_) async {
        if (state.monthYear.isNotEmpty) await loadMonth(state.monthYear);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> updateExpense(Expense expense) async {
    final result = await _updateExpense(expense);
    return result.fold(
      onSuccess: (_) async {
        if (state.monthYear.isNotEmpty) await loadMonth(state.monthYear);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> deleteExpense(int id) async {
    final result = await _deleteExpense(id);
    return result.fold(
      onSuccess: (_) async {
        if (state.monthYear.isNotEmpty) await loadMonth(state.monthYear);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }
}
