import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/expenses_dao.dart';

class ExpensesLocalDataSource {
  const ExpensesLocalDataSource(this._dao);

  final ExpensesDao _dao;

  Future<List<ExpenseRow>> getExpensesForMonth(String monthYear) =>
      _dao.getExpensesForMonth(monthYear);

  Future<ExpenseRow?> getExpenseById(int id) => _dao.getExpenseById(id);

  Future<double> getTotalForMonth(String monthYear) =>
      _dao.getTotalForMonth(monthYear);

  Future<int> insertExpense(ExpensesTableCompanion entry) =>
      _dao.insertExpense(entry);

  Future<bool> updateExpense(ExpensesTableCompanion entry) =>
      _dao.updateExpense(entry);

  Future<int> deleteExpense(int id) => _dao.deleteExpense(id);
}
