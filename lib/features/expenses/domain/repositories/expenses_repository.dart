import '../../../../core/errors/result.dart';
import '../entities/expense.dart';
import '../entities/expense_category.dart';

abstract class ExpensesRepository {
  Future<Result<List<Expense>>> getExpensesForMonth(String monthYear);

  Future<Result<double>> getTotalForMonth(String monthYear);

  Future<Result<Expense>> createExpense({
    required String title,
    required double amount,
    required ExpenseCategory category,
    required String date,
    String? notes,
  });

  Future<Result<Expense>> updateExpense(Expense expense);

  Future<Result<void>> deleteExpense(int id);
}
