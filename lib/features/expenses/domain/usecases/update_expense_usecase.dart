import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/expense.dart';
import '../repositories/expenses_repository.dart';

class UpdateExpenseUseCase {
  const UpdateExpenseUseCase(this._repository);

  final ExpensesRepository _repository;

  Future<Result<Expense>> call(Expense expense) async {
    final trimmedTitle = expense.title.trim();
    if (trimmedTitle.isEmpty) {
      return const Err(ValidationFailure('عنوان المصروف مطلوب'));
    }
    if (expense.amount <= 0) {
      return const Err(
        ValidationFailure('قيمة المصروف يجب أن تكون أكبر من صفر'),
      );
    }
    final trimmedNotes = expense.notes?.trim();
    return _repository.updateExpense(
      expense.copyWith(
        title: trimmedTitle,
        amount: (expense.amount * 100).roundToDouble() / 100,
        notes: (trimmedNotes == null || trimmedNotes.isEmpty)
            ? null
            : trimmedNotes,
        clearNotes: trimmedNotes == null || trimmedNotes.isEmpty,
      ),
    );
  }
}
