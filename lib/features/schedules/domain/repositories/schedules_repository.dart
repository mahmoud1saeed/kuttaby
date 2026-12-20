import '../../../../core/errors/result.dart';
import '../entities/schedule.dart';
import '../entities/schedule_category.dart';

abstract class SchedulesRepository {
  Future<Result<List<Schedule>>> getSchedules({bool activeOnly = false});

  Future<Result<Schedule>> getScheduleById(int id);

  Future<Result<Schedule>> createSchedule({
    required String name,
    required ScheduleCategory category,
    required List<String> days,
    required String startTime,
    required String endTime,
    String? description,
  });

  Future<Result<Schedule>> updateSchedule(Schedule schedule);

  Future<Result<void>> setScheduleActive({
    required int id,
    required bool isActive,
  });

  Future<Result<void>> deleteSchedule(int id);
}
