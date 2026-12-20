import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/schedule.dart';
import '../repositories/schedules_repository.dart';

class UpdateScheduleUseCase {
  const UpdateScheduleUseCase(this._repository);

  final SchedulesRepository _repository;

  Future<Result<Schedule>> call(Schedule schedule) async {
    if (schedule.name.trim().isEmpty) {
      return const Err(ValidationFailure('اسم الموعد مطلوب'));
    }
    if (schedule.days.isEmpty) {
      return const Err(ValidationFailure('اختر يومًا واحدًا على الأقل'));
    }
    return _repository.updateSchedule(
      schedule.copyWith(
        name: schedule.name.trim(),
        startTime: schedule.startTime.trim(),
        endTime: schedule.endTime.trim(),
        description: schedule.description?.trim().isEmpty ?? true
            ? null
            : schedule.description!.trim(),
      ),
    );
  }
}
