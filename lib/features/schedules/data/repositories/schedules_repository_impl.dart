import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/schedule.dart';
import '../../domain/entities/schedule_category.dart';
import '../../domain/repositories/schedules_repository.dart';
import '../datasources/schedules_local_datasource.dart';
import '../mappers/schedule_mapper.dart';

class SchedulesRepositoryImpl implements SchedulesRepository {
  const SchedulesRepositoryImpl(this._localDataSource);

  final SchedulesLocalDataSource _localDataSource;

  @override
  Future<Result<List<Schedule>>> getSchedules({bool activeOnly = false}) async {
    try {
      final rows = activeOnly
          ? await _localDataSource.getActiveSchedules()
          : await _localDataSource.getAllSchedules();
      return Success(rows.map(ScheduleMapper.toEntity).toList());
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل المواعيد'));
    }
  }

  @override
  Future<Result<Schedule>> getScheduleById(int id) async {
    try {
      final row = await _localDataSource.getScheduleById(id);
      if (row == null) {
        return const Err(NotFoundFailure('الموعد غير موجود'));
      }
      return Success(ScheduleMapper.toEntity(row));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل بيانات الموعد'));
    }
  }

  @override
  Future<Result<Schedule>> createSchedule({
    required String name,
    required ScheduleCategory category,
    required List<String> days,
    required String startTime,
    required String endTime,
    String? description,
  }) async {
    try {
      final id = await _localDataSource.insertSchedule(
        ScheduleMapper.toInsertCompanion(
          name: name,
          category: category,
          days: days,
          startTime: startTime,
          endTime: endTime,
          description: description,
        ),
      );
      final row = await _localDataSource.getScheduleById(id);
      if (row == null) {
        return const Err(DatabaseFailure('تعذر قراءة الموعد بعد إضافته'));
      }
      return Success(ScheduleMapper.toEntity(row));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر إضافة الموعد'));
    }
  }

  @override
  Future<Result<Schedule>> updateSchedule(Schedule schedule) async {
    try {
      final updated = await _localDataSource.updateSchedule(
        ScheduleMapper.toUpdateCompanion(schedule),
      );
      if (!updated) {
        return const Err(NotFoundFailure('الموعد غير موجود'));
      }
      return Success(schedule);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحديث الموعد'));
    }
  }

  @override
  Future<Result<void>> setScheduleActive({
    required int id,
    required bool isActive,
  }) async {
    try {
      final count = await _localDataSource.setScheduleActive(
        id,
        isActive: isActive,
      );
      if (count == 0) {
        return const Err(NotFoundFailure('الموعد غير موجود'));
      }
      return const Success(null);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحديث حالة الموعد'));
    }
  }

  @override
  Future<Result<void>> deleteSchedule(int id) async {
    try {
      final count = await _localDataSource.deleteSchedule(id);
      return count == 0
          ? const Err(NotFoundFailure('الموعد غير موجود'))
          : const Success(null);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حذف الموعد'));
    }
  }
}
