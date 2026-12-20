import '../../../../core/errors/result.dart';
import '../entities/session_entity.dart';
import '../repositories/attendance_repository.dart';

class GetScheduleSessionsUseCase {
  const GetScheduleSessionsUseCase(this._repository);

  final AttendanceRepository _repository;

  Future<Result<List<SessionEntity>>> call(
    int scheduleId, {
    String? monthYear,
  }) {
    return _repository.getScheduleSessions(scheduleId, monthYear: monthYear);
  }
}
