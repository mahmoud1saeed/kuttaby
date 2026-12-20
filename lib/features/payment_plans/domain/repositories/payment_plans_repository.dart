import '../../../../core/errors/result.dart';
import '../entities/payment_plan.dart';

abstract class PaymentPlansRepository {
  Stream<void> watchPlansChanged();

  Future<Result<List<PaymentPlan>>> getPlans({bool activeOnly = false});

  Future<Result<PaymentPlan>> createPlan({
    required String name,
    required double defaultAmount,
    int? daysPerWeek,
    String? description,
  });

  Future<Result<PaymentPlan>> updatePlan(PaymentPlan plan);

  Future<Result<void>> setPlanActive({required int id, required bool isActive});

  Future<Result<void>> deletePlan(int id);
}
