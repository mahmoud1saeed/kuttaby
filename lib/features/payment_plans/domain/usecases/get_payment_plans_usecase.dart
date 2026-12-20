import '../../../../core/errors/result.dart';
import '../entities/payment_plan.dart';
import '../repositories/payment_plans_repository.dart';

class GetPaymentPlansUseCase {
  const GetPaymentPlansUseCase(this._repository);

  final PaymentPlansRepository _repository;

  Future<Result<List<PaymentPlan>>> call({bool activeOnly = false}) {
    return _repository.getPlans(activeOnly: activeOnly);
  }
}
