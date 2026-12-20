import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/payment_plan.dart';
import '../../domain/repositories/payment_plans_repository.dart';
import '../datasources/payment_plans_local_datasource.dart';
import '../mappers/payment_plan_mapper.dart';

class PaymentPlansRepositoryImpl implements PaymentPlansRepository {
  const PaymentPlansRepositoryImpl(this._localDataSource);

  final PaymentPlansLocalDataSource _localDataSource;

  @override
  Stream<void> watchPlansChanged() => _localDataSource.watchPlansChanged();

  @override
  Future<Result<List<PaymentPlan>>> getPlans({bool activeOnly = false}) async {
    try {
      final rows = activeOnly
          ? await _localDataSource.getActivePlans()
          : await _localDataSource.getAllPlans();
      return Success(rows.map(PaymentPlanMapper.toEntity).toList());
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل باقات الاشتراك'));
    }
  }

  @override
  Future<Result<PaymentPlan>> createPlan({
    required String name,
    required double defaultAmount,
    int? daysPerWeek,
    String? description,
  }) async {
    try {
      final id = await _localDataSource.insertPlan(
        PaymentPlanMapper.toInsertCompanion(
          name: name,
          defaultAmount: defaultAmount,
          daysPerWeek: daysPerWeek,
          description: description,
        ),
      );
      final row = await _localDataSource.getPlanById(id);
      if (row == null) {
        return const Err(DatabaseFailure('تعذر قراءة الباقة بعد إضافتها'));
      }
      return Success(PaymentPlanMapper.toEntity(row));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر إضافة باقة الاشتراك'));
    }
  }

  @override
  Future<Result<PaymentPlan>> updatePlan(PaymentPlan plan) async {
    try {
      final ok = await _localDataSource.updatePlan(
        PaymentPlanMapper.toUpdateCompanion(plan),
      );
      return ok
          ? Success(plan)
          : const Err(NotFoundFailure('باقة الاشتراك غير موجودة'));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحديث باقة الاشتراك'));
    }
  }

  @override
  Future<Result<void>> setPlanActive({
    required int id,
    required bool isActive,
  }) async {
    try {
      final updated = await _localDataSource.setPlanActive(
        id,
        isActive: isActive,
      );
      return updated == 0
          ? const Err(NotFoundFailure('باقة الاشتراك غير موجودة'))
          : const Success(null);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحديث حالة الباقة'));
    }
  }

  @override
  Future<Result<void>> deletePlan(int id) async {
    try {
      final deleted = await _localDataSource.deletePaymentPlan(id);
      return deleted == 0
          ? const Err(NotFoundFailure('باقة الاشتراك غير موجودة'))
          : const Success(null);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حذف باقة الاشتراك'));
    }
  }
}
