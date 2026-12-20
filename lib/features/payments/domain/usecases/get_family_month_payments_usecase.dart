import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../entities/monthly_payment_summary.dart';
import '../repositories/payments_repository.dart';

class GetFamilyMonthPaymentsUseCase {
  const GetFamilyMonthPaymentsUseCase(this._repository);

  final PaymentsRepository _repository;

  Future<Result<List<MonthlyPaymentSummary>>> call({
    required int familyId,
    required String monthYear,
  }) async {
    if (!MonthYearHelper.isValid(monthYear)) {
      return const Err(ValidationFailure('صيغة الشهر غير صالحة (YYYY-MM)'));
    }
    final genRes = await _repository.generateMonthBilling(monthYear);
    if (genRes is Err<int>) return Err(genRes.failure);
    return _repository.getFamilyMonthPayments(
      familyId: familyId,
      monthYear: monthYear,
    );
  }
}
