import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/expense.dart';
import '../entities/expense_category.dart';
import '../repositories/expenses_repository.dart';

class CreateExpenseUseCase {
  const CreateExpenseUseCase(this._repository);

  final ExpensesRepository _repository;

  Future<Result<Expense>> call({
    required String title,
    required double amount,
    required ExpenseCategory category,
    required String date,
    String? notes,
  }) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      return const Err(ValidationFailure('عنوان المصروف مطلوب'));
    }
    if (amount <= 0) {
      return const Err(
        ValidationFailure('قيمة المصروف يجب أن تكون أكبر من صفر'),
      );
    }
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(date)) {
      return const Err(ValidationFailure('تاريخ المصروف غير صالح'));
    }
    final trimmedNotes = notes?.trim();
    return _repository.createExpense(
      title: trimmedTitle,
      amount: (amount * 100).roundToDouble() / 100,
      category: category,
      date: date,
      notes: (trimmedNotes == null || trimmedNotes.isEmpty)
          ? null
          : trimmedNotes,
    );
  }
}
