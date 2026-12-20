import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../entities/expense.dart';
import '../repositories/expenses_repository.dart';

class GetExpensesByMonthUseCase {
  const GetExpensesByMonthUseCase(this._repository);

  final ExpensesRepository _repository;

  Future<Result<List<Expense>>> call(String monthYear) async {
    if (!MonthYearHelper.isValid(monthYear)) {
      return const Err(ValidationFailure('صيغة الشهر غير صالحة (YYYY-MM)'));
    }
    return _repository.getExpensesForMonth(monthYear);
  }
}
