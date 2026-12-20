import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../repositories/payments_repository.dart';

class GenerateMonthBillingUseCase {
  const GenerateMonthBillingUseCase(this._repository);

  final PaymentsRepository _repository;

  Future<Result<int>> call(String monthYear) async {
    if (!MonthYearHelper.isValid(monthYear)) {
      return const Err(ValidationFailure('صيغة الشهر غير صالحة (YYYY-MM)'));
    }
    return _repository.generateMonthBilling(monthYear);
  }
}
