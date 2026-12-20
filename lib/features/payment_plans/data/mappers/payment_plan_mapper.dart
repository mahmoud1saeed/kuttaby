import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/payment_plan.dart';

abstract final class PaymentPlanMapper {
  static PaymentPlan toEntity(PaymentPlanRow row) => PaymentPlan(
    id: row.id,
    name: row.name,
    defaultAmount: row.defaultAmount,
    daysPerWeek: row.daysPerWeek,
    description: row.description,
    isActive: row.isActive,
  );

  static PaymentPlansTableCompanion toInsertCompanion({
    required String name,
    required double defaultAmount,
    int? daysPerWeek,
    String? description,
  }) => PaymentPlansTableCompanion.insert(
    name: name,
    defaultAmount: defaultAmount,
    daysPerWeek: Value(daysPerWeek),
    description: Value(description),
  );

  static PaymentPlansTableCompanion toUpdateCompanion(PaymentPlan plan) =>
      PaymentPlansTableCompanion(
        id: Value(plan.id),
        name: Value(plan.name),
        defaultAmount: Value(plan.defaultAmount),
        daysPerWeek: Value(plan.daysPerWeek),
        description: Value(plan.description),
        isActive: Value(plan.isActive),
      );
}
