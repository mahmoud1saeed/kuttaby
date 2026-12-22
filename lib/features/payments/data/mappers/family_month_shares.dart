import '../../../../core/database/app_database.dart';
import '../../../../core/utils/month_year_helper.dart';
import '../../../students/domain/entities/student_enums.dart';
import 'family_billing_calculator.dart';

Map<int, double> computeMonthFamilyShares({
  required List<StudentRow> activeStudents,
  required String monthYear,
  required Map<int, PaymentPlanRow> plans,
  required Map<int, FamilyRow> families,
}) {
  final byFamily = <int, List<StudentRow>>{};
  for (final s in activeStudents) {
    final fId = s.familyId;
    if (fId == null) continue;
    if (MonthYearHelper.fromDate(s.createdAt).compareTo(monthYear) > 0) {
      continue;
    }
    if (FeeType.fromValue(s.feeType) == FeeType.exempt ||
        FamilyBillingCalculator.hasMissingPlan(s, plans)) {
      continue;
    }
    byFamily.putIfAbsent(fId, () => []).add(s);
  }
  final result = <int, double>{};
  for (final entry in byFamily.entries) {
    result.addAll(
      FamilyBillingCalculator.computeFamilyShares(
        family: families[entry.key],
        activeBilledSiblings: entry.value,
        plans: plans,
      ),
    );
  }
  return result;
}
