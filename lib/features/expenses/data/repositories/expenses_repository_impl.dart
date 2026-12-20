import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/expense.dart';
import '../../domain/entities/expense_category.dart';
import '../../domain/repositories/expenses_repository.dart';
import '../datasources/expenses_local_datasource.dart';
import '../mappers/expense_mapper.dart';

class ExpensesRepositoryImpl implements ExpensesRepository {
  const ExpensesRepositoryImpl(this._localDataSource);

  final ExpensesLocalDataSource _localDataSource;

  @override
  Future<Result<List<Expense>>> getExpensesForMonth(String monthYear) async {
    try {
      final rows = await _localDataSource.getExpensesForMonth(monthYear);
      return Success(rows.map(ExpenseMapper.toEntity).toList());
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل المصروفات'));
    }
  }

  @override
  Future<Result<double>> getTotalForMonth(String monthYear) async {
    try {
      return Success(await _localDataSource.getTotalForMonth(monthYear));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حساب إجمالي المصروفات'));
    }
  }

  @override
  Future<Result<Expense>> createExpense({
    required String title,
    required double amount,
    required ExpenseCategory category,
    required String date,
    String? notes,
  }) async {
    try {
      final id = await _localDataSource.insertExpense(
        ExpenseMapper.toInsertCompanion(
          title: title,
          amount: amount,
          category: category,
          date: date,
          notes: notes,
        ),
      );
      final row = await _localDataSource.getExpenseById(id);
      if (row == null) {
        return const Err(DatabaseFailure('تعذر قراءة المصروف بعد إضافته'));
      }
      return Success(ExpenseMapper.toEntity(row));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر إضافة المصروف'));
    }
  }

  @override
  Future<Result<Expense>> updateExpense(Expense expense) async {
    try {
      final ok = await _localDataSource.updateExpense(
        ExpenseMapper.toUpdateCompanion(expense),
      );
      return ok
          ? Success(expense)
          : const Err(NotFoundFailure('المصروف غير موجود'));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحديث المصروف'));
    }
  }

  @override
  Future<Result<void>> deleteExpense(int id) async {
    try {
      final deleted = await _localDataSource.deleteExpense(id);
      return deleted == 0
          ? const Err(NotFoundFailure('المصروف غير موجود'))
          : const Success(null);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حذف المصروف'));
    }
  }
}
