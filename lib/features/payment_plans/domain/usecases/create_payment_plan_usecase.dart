import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/payment_plan.dart';
import '../repositories/payment_plans_repository.dart';

class CreatePaymentPlanUseCase {
  const CreatePaymentPlanUseCase(this._repository);

  final PaymentPlansRepository _repository;

  Future<Result<PaymentPlan>> call({
    required String name,
    required double defaultAmount,
    int? daysPerWeek,
    String? description,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      return const Err(ValidationFailure('اسم الباقة مطلوب'));
    }
    if (defaultAmount < 0) {
      return const Err(ValidationFailure('قيمة الباقة يجب أن تكون 0 أو أكثر'));
    }
    if (daysPerWeek != null && (daysPerWeek < 1 || daysPerWeek > 7)) {
      return const Err(
        ValidationFailure('عدد الأيام الأسبوعية يجب أن يكون بين 1 و 7'),
      );
    }
    final trimmedDesc = description?.trim();
    return _repository.createPlan(
      name: trimmedName,
      defaultAmount: (defaultAmount * 100).roundToDouble() / 100,
      daysPerWeek: daysPerWeek,
      description: (trimmedDesc == null || trimmedDesc.isEmpty)
          ? null
          : trimmedDesc,
    );
  }
}
