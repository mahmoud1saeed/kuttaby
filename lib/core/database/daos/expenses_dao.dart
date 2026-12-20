import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/expenses_table.dart';

part 'expenses_dao.g.dart';

@DriftAccessor(tables: [ExpensesTable])
class ExpensesDao extends DatabaseAccessor<AppDatabase>
    with _$ExpensesDaoMixin {
  ExpensesDao(super.db);

  Future<List<ExpenseRow>> getExpensesForMonth(String monthYear) {
    return (select(expensesTable)
          ..where((t) => t.date.like('$monthYear-%'))
          ..orderBy([
            (t) => OrderingTerm.desc(t.date),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .get();
  }

  Future<ExpenseRow?> getExpenseById(int id) {
    return (select(
      expensesTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<double> getTotalForMonth(String monthYear) async {
    final rows = await getExpensesForMonth(monthYear);
    final raw = rows.fold<double>(0, (acc, row) => acc + row.amount);
    return (raw * 100).roundToDouble() / 100;
  }

  Future<int> insertExpense(ExpensesTableCompanion entry) {
    return into(expensesTable).insert(entry);
  }

  Future<bool> updateExpense(ExpensesTableCompanion entry) {
    return update(expensesTable).replace(entry);
  }

  Future<int> deleteExpense(int id) {
    return (delete(expensesTable)..where((t) => t.id.equals(id))).go();
  }
}
