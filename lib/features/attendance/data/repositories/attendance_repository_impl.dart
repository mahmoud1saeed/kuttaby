import '../../../../core/database/app_database.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/absence_alert.dart';
import '../../domain/entities/attendance_enums.dart';
import '../../domain/entities/session_attendance_detail.dart';
import '../../domain/entities/session_entity.dart';
import '../../domain/entities/student_attendance_summary.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../datasources/attendance_local_datasource.dart';
import '../mappers/attendance_detail_builder.dart';
import '../mappers/attendance_mapper.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  const AttendanceRepositoryImpl(this._ds);

  final AttendanceLocalDataSource _ds;

  @override
  Future<Result<SessionAttendanceDetail>> getSessionAttendance({
    required int scheduleId,
    required String date,
  }) async {
    try {
      final detail = await AttendanceDetailBuilder.loadSessionDetail(
        _ds,
        scheduleId: scheduleId,
        date: date,
      );
      return detail == null
          ? const Err(NotFoundFailure('الموعد غير موجود'))
          : Success(detail);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل كشف الحضور'));
    }
  }

  @override
  Future<Result<SessionEntity>> saveSessionAttendance({
    required int scheduleId,
    required String date,
    required Map<int, AttendanceStatus> statusesByStudentId,
  }) => _wrapSession(
    () => _ds.saveSessionAttendance(
      scheduleId: scheduleId,
      date: date,
      statusesByStudentId: statusesByStudentId,
    ),
    'تعذر حفظ الحضور',
  );

  @override
  Future<Result<SessionEntity>> markSessionCanceled({
    required int scheduleId,
    required String date,
    String? reason,
  }) => _wrapSession(
    () => _ds.setSessionStatus(
      scheduleId: scheduleId,
      date: date,
      status: SessionStatus.canceled,
      cancellationReason: reason,
    ),
    'تعذر إلغاء الحصة',
  );

  @override
  Future<Result<SessionEntity>> reopenSession({
    required int scheduleId,
    required String date,
  }) => _wrapSession(
    () => _ds.setSessionStatus(
      scheduleId: scheduleId,
      date: date,
      status: SessionStatus.held,
    ),
    'تعذر إعادة فتح الحصة',
  );

  Future<Result<SessionEntity>> _wrapSession(
    Future<SessionRow> Function() action,
    String errorMessage,
  ) async {
    try {
      return Success(AttendanceMapper.sessionFromRow(await action()));
    } catch (_) {
      return Err(DatabaseFailure(errorMessage));
    }
  }

  @override
  Future<Result<List<SessionEntity>>> getScheduleSessions(
    int scheduleId, {
    String? monthYear,
  }) async {
    try {
      final rows = await _ds.getSessionsForSchedule(
        scheduleId,
        monthYear: monthYear,
      );
      return Success(rows.map(AttendanceMapper.sessionFromRow).toList());
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل سجل الحصص'));
    }
  }

  @override
  Future<Result<StudentAttendanceSummary>> getStudentMonthlyAttendance({
    required int studentId,
    required String monthYear,
  }) async {
    try {
      return Success(
        await AttendanceDetailBuilder.loadStudentMonthlySummary(
          _ds,
          studentId: studentId,
          monthYear: monthYear,
        ),
      );
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل سجل حضور الطالب'));
    }
  }

  @override
  Future<Result<List<AbsenceAlert>>> getAbsenceAlerts({
    required int threshold,
  }) async {
    try {
      return Success(
        AttendanceDetailBuilder.buildAbsenceAlerts(
          students: await _ds.getAllStudents(),
          schedules: await _ds.getAllSchedules(),
          families: await _ds.getAllFamilies(),
          sessions: await _ds.getAllSessions(),
          records: await _ds.getAllRecords(),
          threshold: threshold,
        ),
      );
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حساب تنبيهات الغياب'));
    }
  }
}
