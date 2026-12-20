import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../repositories/payments_repository.dart';

class UndoBulkPaymentUseCase {
  const UndoBulkPaymentUseCase(this._repository);

  final PaymentsRepository _repository;

  Future<Result<int>> call(String batchId) async {
    final trimmed = batchId.trim();
    if (trimmed.isEmpty) {
      return const Err(ValidationFailure('معرف الدفعة المجمعة غير صالح'));
    }
    return _repository.undoBulkPayment(trimmed);
  }
}
