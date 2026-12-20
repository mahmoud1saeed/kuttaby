import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/session_attendance_detail.dart';
import '../repositories/attendance_repository.dart';

class GetSessionAttendanceUseCase {
  const GetSessionAttendanceUseCase(this._repository);

  final AttendanceRepository _repository;

  static final RegExp _isoDatePattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  Future<Result<SessionAttendanceDetail>> call({
    required int scheduleId,
    required String date,
  }) async {
    final trimmed = date.trim();
    if (!_isoDatePattern.hasMatch(trimmed)) {
      return const Err(ValidationFailure('تاريخ الحصة غير صالح'));
    }
    return _repository.getSessionAttendance(
      scheduleId: scheduleId,
      date: trimmed,
    );
  }
}
