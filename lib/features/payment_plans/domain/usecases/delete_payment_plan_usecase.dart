import '../../../../core/errors/result.dart';
import '../repositories/payment_plans_repository.dart';

class DeletePaymentPlanUseCase {
  const DeletePaymentPlanUseCase(this._repository);

  final PaymentPlansRepository _repository;

  Future<Result<void>> call(int id) {
    return _repository.deletePlan(id);
  }
}
