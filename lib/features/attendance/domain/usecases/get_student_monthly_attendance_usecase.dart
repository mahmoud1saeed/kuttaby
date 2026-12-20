import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../entities/student_attendance_summary.dart';
import '../repositories/attendance_repository.dart';

class GetStudentMonthlyAttendanceUseCase {
  const GetStudentMonthlyAttendanceUseCase(this._repository);

  final AttendanceRepository _repository;

  static final RegExp _monthPattern = RegExp(r'^\d{4}-(0[1-9]|1[0-2])$');

  Future<Result<StudentAttendanceSummary>> call({
    required int studentId,
    required String monthYear,
  }) async {
    if (!_monthPattern.hasMatch(monthYear)) {
      return const Err(ValidationFailure('الشهر المحدد غير صالح'));
    }
    return _repository.getStudentMonthlyAttendance(
      studentId: studentId,
      monthYear: monthYear,
    );
  }
}
