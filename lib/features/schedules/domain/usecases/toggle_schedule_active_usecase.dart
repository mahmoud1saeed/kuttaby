import '../../../../core/errors/result.dart';
import '../repositories/schedules_repository.dart';

class ToggleScheduleActiveUseCase {
  const ToggleScheduleActiveUseCase(this._repository);

  final SchedulesRepository _repository;

  Future<Result<void>> call({required int id, required bool isActive}) {
    return _repository.setScheduleActive(id: id, isActive: isActive);
  }
}
