import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/attendance_enums.dart';
import '../entities/session_entity.dart';
import '../repositories/attendance_repository.dart';

class SaveSessionAttendanceUseCase {
  const SaveSessionAttendanceUseCase(this._repository);

  final AttendanceRepository _repository;

  static final RegExp _isoDatePattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  Future<Result<SessionEntity>> call({
    required int scheduleId,
    required String date,
    required Map<int, AttendanceStatus> statusesByStudentId,
  }) async {
    final trimmed = date.trim();
    if (!_isoDatePattern.hasMatch(trimmed)) {
      return const Err(ValidationFailure('تاريخ الحصة غير صالح'));
    }
    return _repository.saveSessionAttendance(
      scheduleId: scheduleId,
      date: trimmed,
      statusesByStudentId: statusesByStudentId,
    );
  }
}
