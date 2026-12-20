import '../../../../core/errors/result.dart';
import '../entities/schedule.dart';
import '../repositories/schedules_repository.dart';

class GetSchedulesUseCase {
  const GetSchedulesUseCase(this._repository);

  final SchedulesRepository _repository;

  Future<Result<List<Schedule>>> call({bool activeOnly = false}) {
    return _repository.getSchedules(activeOnly: activeOnly);
  }
}
