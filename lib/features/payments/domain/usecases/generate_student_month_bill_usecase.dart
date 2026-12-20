import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../entities/monthly_payment.dart';
import '../repositories/payments_repository.dart';

class GenerateStudentMonthBillUseCase {
  const GenerateStudentMonthBillUseCase(this._repository);

  final PaymentsRepository _repository;

  Future<Result<MonthlyPayment>> call({
    required int studentId,
    required String monthYear,
  }) async {
    if (!MonthYearHelper.isValid(monthYear)) {
      return const Err(ValidationFailure('صيغة الشهر غير صالحة (YYYY-MM)'));
    }
    return _repository.generateStudentMonthBill(
      studentId: studentId,
      monthYear: monthYear,
    );
  }
}
