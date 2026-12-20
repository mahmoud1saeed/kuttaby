import '../../../../core/errors/result.dart';
import '../entities/payment_transaction.dart';
import '../repositories/payments_repository.dart';

class GetTransactionsForPaymentUseCase {
  const GetTransactionsForPaymentUseCase(this._repository);

  final PaymentsRepository _repository;

  Future<Result<List<PaymentTransaction>>> call(int monthlyPaymentId) {
    return _repository.getTransactionsForPayment(monthlyPaymentId);
  }
}
