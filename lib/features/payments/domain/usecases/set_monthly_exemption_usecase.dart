import '../../../../core/errors/result.dart';
import '../entities/monthly_payment.dart';
import '../repositories/payments_repository.dart';

class SetMonthlyExemptionUseCase {
  const SetMonthlyExemptionUseCase(this._repository);

  final PaymentsRepository _repository;

  Future<Result<MonthlyPayment>> call({
    required int monthlyPaymentId,
    required bool exempt,
    String? notes,
  }) {
    final trimmed = notes?.trim();
    return _repository.setMonthlyExemption(
      monthlyPaymentId: monthlyPaymentId,
      exempt: exempt,
      notes: (trimmed == null || trimmed.isEmpty) ? null : trimmed,
    );
  }
}
