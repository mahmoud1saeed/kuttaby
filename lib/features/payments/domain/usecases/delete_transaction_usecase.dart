import '../../../../core/errors/result.dart';
import '../repositories/payments_repository.dart';

class DeleteTransactionUseCase {
  const DeleteTransactionUseCase(this._repository);

  final PaymentsRepository _repository;

  Future<Result<void>> call(int transactionId) {
    return _repository.deleteTransaction(transactionId);
  }
}
