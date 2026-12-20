import 'package:equatable/equatable.dart';

import '../../domain/entities/expense.dart';

enum ExpensesStatus { initial, loading, loaded, error }

class ExpensesState extends Equatable {
  const ExpensesState({
    this.status = ExpensesStatus.initial,
    this.monthYear = '',
    this.expenses = const [],
    this.errorMessage,
  });

  final ExpensesStatus status;
  final String monthYear;
  final List<Expense> expenses;
  final String? errorMessage;

  double get totalAmount {
    final raw = expenses.fold<double>(0, (acc, e) => acc + e.amount);
    return (raw * 100).roundToDouble() / 100;
  }

  ExpensesState copyWith({
    ExpensesStatus? status,
    String? monthYear,
    List<Expense>? expenses,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ExpensesState(
      status: status ?? this.status,
      monthYear: monthYear ?? this.monthYear,
      expenses: expenses ?? this.expenses,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, monthYear, expenses, errorMessage];
}
