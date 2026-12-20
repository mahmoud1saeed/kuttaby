import '../../../../core/errors/result.dart';
import '../repositories/schedules_repository.dart';

class DeleteScheduleUseCase {
  const DeleteScheduleUseCase(this._repository);

  final SchedulesRepository _repository;

  Future<Result<void>> call(int id) {
    return _repository.deleteSchedule(id);
  }
}
