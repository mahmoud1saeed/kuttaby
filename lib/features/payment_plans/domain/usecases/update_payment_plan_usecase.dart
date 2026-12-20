import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/payment_plan.dart';
import '../repositories/payment_plans_repository.dart';

class UpdatePaymentPlanUseCase {
  const UpdatePaymentPlanUseCase(this._repository);

  final PaymentPlansRepository _repository;

  Future<Result<PaymentPlan>> call(PaymentPlan plan) async {
    final trimmedName = plan.name.trim();
    if (trimmedName.isEmpty) {
      return const Err(ValidationFailure('اسم الباقة مطلوب'));
    }
    if (plan.defaultAmount < 0) {
      return const Err(ValidationFailure('قيمة الباقة يجب أن تكون 0 أو أكثر'));
    }
    if (plan.daysPerWeek != null &&
        (plan.daysPerWeek! < 1 || plan.daysPerWeek! > 7)) {
      return const Err(
        ValidationFailure('عدد الأيام الأسبوعية يجب أن يكون بين 1 و 7'),
      );
    }
    final trimmedDesc = plan.description?.trim();
    return _repository.updatePlan(
      plan.copyWith(
        name: trimmedName,
        defaultAmount: (plan.defaultAmount * 100).roundToDouble() / 100,
        description: (trimmedDesc == null || trimmedDesc.isEmpty)
            ? null
            : trimmedDesc,
        clearDescription: trimmedDesc == null || trimmedDesc.isEmpty,
      ),
    );
  }
}
