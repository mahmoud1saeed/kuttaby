import '../../../../core/errors/result.dart';
import '../repositories/expenses_repository.dart';

class DeleteExpenseUseCase {
  const DeleteExpenseUseCase(this._repository);

  final ExpensesRepository _repository;

  Future<Result<void>> call(int id) => _repository.deleteExpense(id);
}
