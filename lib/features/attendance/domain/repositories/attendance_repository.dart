import '../../../../core/errors/result.dart';
import '../entities/absence_alert.dart';
import '../entities/attendance_enums.dart';
import '../entities/session_attendance_detail.dart';
import '../entities/session_entity.dart';
import '../entities/student_attendance_summary.dart';

abstract class AttendanceRepository {
  Future<Result<SessionAttendanceDetail>> getSessionAttendance({
    required int scheduleId,
    required String date,
  });

  Future<Result<SessionEntity>> saveSessionAttendance({
    required int scheduleId,
    required String date,
    required Map<int, AttendanceStatus> statusesByStudentId,
  });

  Future<Result<SessionEntity>> markSessionCanceled({
    required int scheduleId,
    required String date,
    String? reason,
  });

  Future<Result<SessionEntity>> reopenSession({
    required int scheduleId,
    required String date,
  });

  Future<Result<List<SessionEntity>>> getScheduleSessions(
    int scheduleId, {
    String? monthYear,
  });

  Future<Result<StudentAttendanceSummary>> getStudentMonthlyAttendance({
    required int studentId,
    required String monthYear,
  });

  Future<Result<List<AbsenceAlert>>> getAbsenceAlerts({required int threshold});
}
