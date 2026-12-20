import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/session_entity.dart';
import '../repositories/attendance_repository.dart';

class MarkSessionCanceledUseCase {
  const MarkSessionCanceledUseCase(this._repository);

  final AttendanceRepository _repository;

  static final RegExp _isoDatePattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  Future<Result<SessionEntity>> call({
    required int scheduleId,
    required String date,
    String? reason,
  }) async {
    final trimmed = date.trim();
    if (!_isoDatePattern.hasMatch(trimmed)) {
      return const Err(ValidationFailure('تاريخ الحصة غير صالح'));
    }
    final cleanReason = reason?.trim();
    return _repository.markSessionCanceled(
      scheduleId: scheduleId,
      date: trimmed,
      reason: (cleanReason == null || cleanReason.isEmpty) ? null : cleanReason,
    );
  }
}
