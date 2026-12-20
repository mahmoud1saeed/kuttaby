import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/expense.dart';
import '../../domain/entities/expense_category.dart';

abstract final class ExpenseMapper {
  static Expense toEntity(ExpenseRow row) => Expense(
    id: row.id,
    title: row.title,
    amount: row.amount,
    category: ExpenseCategory.fromValue(row.category),
    date: row.date,
    notes: row.notes,
  );

  static ExpensesTableCompanion toInsertCompanion({
    required String title,
    required double amount,
    required ExpenseCategory category,
    required String date,
    String? notes,
  }) => ExpensesTableCompanion.insert(
    title: title,
    amount: amount,
    category: Value(category.value),
    date: date,
    notes: Value(notes),
  );

  static ExpensesTableCompanion toUpdateCompanion(Expense e) =>
      ExpensesTableCompanion(
        id: Value(e.id),
        title: Value(e.title),
        amount: Value(e.amount),
        category: Value(e.category.value),
        date: Value(e.date),
        notes: Value(e.notes),
      );
}
