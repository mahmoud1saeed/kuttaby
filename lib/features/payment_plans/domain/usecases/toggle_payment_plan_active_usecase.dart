import '../../../../core/errors/result.dart';
import '../repositories/payment_plans_repository.dart';

class TogglePaymentPlanActiveUseCase {
  const TogglePaymentPlanActiveUseCase(this._repository);

  final PaymentPlansRepository _repository;

  Future<Result<void>> call({required int id, required bool isActive}) {
    return _repository.setPlanActive(id: id, isActive: isActive);
  }
}
