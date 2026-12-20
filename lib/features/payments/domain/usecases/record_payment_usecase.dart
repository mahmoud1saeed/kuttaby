import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/billing_calculator.dart';
import '../entities/payment_transaction.dart';
import '../repositories/payments_repository.dart';

class RecordPaymentUseCase {
  const RecordPaymentUseCase(this._repository);

  final PaymentsRepository _repository;

  Future<Result<PaymentTransaction>> call({
    required int monthlyPaymentId,
    required double amount,
    DateTime? paidAt,
    String? notes,
  }) async {
    final rounded = BillingCalculator.roundMoney(amount);
    if (rounded <= 0) {
      return const Err(
        ValidationFailure('المبلغ المدفوع يجب أن يكون أكبر من صفر'),
      );
    }
    final trimmed = notes?.trim();
    return _repository.recordPayment(
      monthlyPaymentId: monthlyPaymentId,
      amount: rounded,
      paidAt: paidAt ?? DateTime.now(),
      notes: (trimmed == null || trimmed.isEmpty) ? null : trimmed,
    );
  }
}
