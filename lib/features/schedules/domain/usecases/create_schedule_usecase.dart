import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/schedule.dart';
import '../entities/schedule_category.dart';
import '../repositories/schedules_repository.dart';

class CreateScheduleUseCase {
  const CreateScheduleUseCase(this._repository);

  final SchedulesRepository _repository;

  Future<Result<Schedule>> call({
    required String name,
    required ScheduleCategory category,
    required List<String> days,
    required String startTime,
    required String endTime,
    String? description,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      return const Err(ValidationFailure('اسم الموعد مطلوب'));
    }
    if (days.isEmpty) {
      return const Err(ValidationFailure('اختر يومًا واحدًا على الأقل'));
    }
    if (startTime.trim().isEmpty || endTime.trim().isEmpty) {
      return const Err(ValidationFailure('وقت البداية والنهاية مطلوبان'));
    }

    return _repository.createSchedule(
      name: trimmedName,
      category: category,
      days: days,
      startTime: startTime.trim(),
      endTime: endTime.trim(),
      description: description?.trim().isEmpty ?? true
          ? null
          : description!.trim(),
    );
  }
}
