import '../../../../core/errors/result.dart';
import '../entities/monthly_payment.dart';
import '../repositories/payments_repository.dart';

class GetStudentPaymentsUseCase {
  const GetStudentPaymentsUseCase(this._repository);

  final PaymentsRepository _repository;

  Future<Result<List<MonthlyPayment>>> call(int studentId) {
    return _repository.getStudentPayments(studentId);
  }
}
