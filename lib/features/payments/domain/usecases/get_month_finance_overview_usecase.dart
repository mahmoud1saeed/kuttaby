import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../../../expenses/domain/repositories/expenses_repository.dart';
import '../entities/billing_calculator.dart';
import '../entities/month_finance_overview.dart';
import '../entities/payment_status.dart';
import '../repositories/payments_repository.dart';

class GetMonthFinanceOverviewUseCase {
  const GetMonthFinanceOverviewUseCase(
    this._paymentsRepository,
    this._expensesRepository,
  );

  final PaymentsRepository _paymentsRepository;
  final ExpensesRepository _expensesRepository;

  Future<Result<MonthFinanceOverview>> call(String monthYear) async {
    if (!MonthYearHelper.isValid(monthYear)) {
      return const Err(ValidationFailure('صيغة الشهر غير صالحة (YYYY-MM)'));
    }
    final genRes = await _paymentsRepository.generateMonthBilling(monthYear);
    if (genRes is Err<int>) return Err(genRes.failure);

    final billsRes = await _paymentsRepository.getMonthPayments(monthYear);
    if (billsRes is Err) return Err(billsRes.failureOrNull!);

    final expRes = await _expensesRepository.getTotalForMonth(monthYear);
    if (expRes is Err<double>) return Err(expRes.failure);

    final bills = billsRes.dataOrNull ?? const [];
    double totalDue = 0;
    double totalCollected = 0;
    double totalRemaining = 0;
    var full = 0;
    var partial = 0;
    var unpaid = 0;
    var exempt = 0;

    for (final item in bills) {
      final p = item.payment;
      totalCollected += p.paidAmount;
      if (p.status != PaymentStatus.exempt) {
        totalDue += p.requiredAmount;
        totalRemaining += p.remainingAmount;
      }
      switch (p.status) {
        case PaymentStatus.full:
          full++;
        case PaymentStatus.partial:
          partial++;
        case PaymentStatus.unpaid:
          unpaid++;
        case PaymentStatus.exempt:
          exempt++;
      }
    }

    return Success(
      MonthFinanceOverview(
        monthYear: monthYear,
        totalDue: BillingCalculator.roundMoney(totalDue),
        totalCollected: BillingCalculator.roundMoney(totalCollected),
        totalRemaining: BillingCalculator.roundMoney(totalRemaining),
        totalExpenses: BillingCalculator.roundMoney(expRes.dataOrNull ?? 0),
        fullCount: full,
        partialCount: partial,
        unpaidCount: unpaid,
        exemptCount: exempt,
      ),
    );
  }
}
