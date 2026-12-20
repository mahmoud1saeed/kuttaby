import '../../../../core/errors/result.dart';
import '../entities/session_entity.dart';
import '../repositories/attendance_repository.dart';

class ReopenSessionUseCase {
  const ReopenSessionUseCase(this._repository);

  final AttendanceRepository _repository;

  Future<Result<SessionEntity>> call({
    required int scheduleId,
    required String date,
  }) {
    return _repository.reopenSession(scheduleId: scheduleId, date: date.trim());
  }
}
