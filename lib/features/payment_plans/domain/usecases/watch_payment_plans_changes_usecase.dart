import '../repositories/payment_plans_repository.dart';

class WatchPaymentPlansChangesUseCase {
  const WatchPaymentPlansChangesUseCase(this._repository);

  final PaymentPlansRepository _repository;

  Stream<void> call() => _repository.watchPlansChanged();
}
