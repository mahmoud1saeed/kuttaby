import '../../../../core/errors/result.dart';
import '../entities/absence_alert.dart';
import '../repositories/attendance_repository.dart';

class GetAbsenceAlertsUseCase {
  const GetAbsenceAlertsUseCase(this._repository);

  final AttendanceRepository _repository;

  Future<Result<List<AbsenceAlert>>> call({required int threshold}) {
    return _repository.getAbsenceAlerts(threshold: threshold);
  }
}
