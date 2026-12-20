import '../../../../core/database/app_database.dart';
import '../../domain/entities/absence_alert.dart';
import '../../domain/entities/attendance_enums.dart';
import '../../domain/entities/session_attendance_detail.dart';
import '../../domain/entities/student_attendance_summary.dart';
import '../../domain/services/consecutive_absence_calculator.dart';
import '../datasources/attendance_local_datasource.dart';
import 'attendance_mapper.dart';

abstract final class AttendanceDetailBuilder {
  static Future<SessionAttendanceDetail?> loadSessionDetail(
    AttendanceLocalDataSource ds, {
    required int scheduleId,
    required String date,
  }) async {
    final schedule = await ds.getScheduleById(scheduleId);
    if (schedule == null) return null;
    final sessionRow = await ds.getSessionByScheduleAndDate(scheduleId, date);
    final sessionRecords = sessionRow == null
        ? const <AttendanceRecordRow>[]
        : await ds.getRecordsForSession(sessionRow.id);
    final scheduleStudents = await ds.getStudentsInSchedule(scheduleId);
    final savedIds = sessionRecords.map((r) => r.studentId).toSet();
    final scheduleIds = scheduleStudents.map((s) => s.id).toSet();
    final allStudents = savedIds.any((id) => !scheduleIds.contains(id))
        ? await ds.getAllStudents()
        : const <StudentRow>[];
    return buildSessionDetail(
      scheduleId: scheduleId,
      scheduleName: schedule.name,
      date: date,
      sessionRow: sessionRow,
      scheduleStudents: scheduleStudents,
      allStudents: allStudents,
      sessionRecords: sessionRecords,
    );
  }

  static Future<StudentAttendanceSummary> loadStudentMonthlySummary(
    AttendanceLocalDataSource ds, {
    required int studentId,
    required String monthYear,
  }) async {
    final sessions = await ds.getAllSessions();
    final heldIds = sessions
        .where((s) => SessionStatus.fromDb(s.status) == SessionStatus.held)
        .map((s) => s.id)
        .toSet();
    final rows = await ds.getRecordsForStudentInMonth(studentId, monthYear);
    return StudentAttendanceSummary(
      monthYear: monthYear,
      records: rows
          .where((r) => heldIds.contains(r.sessionId))
          .map(AttendanceMapper.recordFromRow)
          .toList(),
    );
  }

  static SessionAttendanceDetail buildSessionDetail({
    required int scheduleId,
    required String scheduleName,
    required String date,
    required SessionRow? sessionRow,
    required List<StudentRow> scheduleStudents,
    required List<StudentRow> allStudents,
    required List<AttendanceRecordRow> sessionRecords,
  }) {
    final savedByStudent = {
      for (final r in sessionRecords)
        r.studentId: AttendanceStatus.fromDb(r.status),
    };
    final entries = <SessionAttendanceEntry>[];
    final includedIds = <int>{};

    for (final student in scheduleStudents) {
      final hasSaved = savedByStudent.containsKey(student.id);
      if (!student.isActive && !hasSaved) continue;
      includedIds.add(student.id);
      entries.add(
        SessionAttendanceEntry(
          studentId: student.id,
          studentName: student.name,
          status: savedByStudent[student.id] ?? AttendanceStatus.present,
          isActive: student.isActive,
        ),
      );
    }

    // Preserve historical records for students transferred to other schedules.
    for (final student in allStudents) {
      if (includedIds.contains(student.id)) continue;
      final savedStatus = savedByStudent[student.id];
      if (savedStatus == null) continue;
      entries.add(
        SessionAttendanceEntry(
          studentId: student.id,
          studentName: student.name,
          status: savedStatus,
          isActive: student.isActive,
        ),
      );
    }

    return SessionAttendanceDetail(
      scheduleId: scheduleId,
      scheduleName: scheduleName,
      date: date,
      session: sessionRow == null
          ? null
          : AttendanceMapper.sessionFromRow(sessionRow),
      entries: entries,
    );
  }

  static List<AbsenceAlert> buildAbsenceAlerts({
    required List<StudentRow> students,
    required List<ScheduleRow> schedules,
    required List<FamilyRow> families,
    required List<SessionRow> sessions,
    required List<AttendanceRecordRow> records,
    required int threshold,
  }) {
    final scheduleNames = {for (final s in schedules) s.id: s.name};
    final familyPhones = {for (final f in families) f.id: f.parentPhone};

    final refs = students.map((s) {
      final ownPhone = s.phone?.trim();
      final phone = (ownPhone != null && ownPhone.isNotEmpty)
          ? ownPhone
          : (s.familyId == null ? null : familyPhones[s.familyId!]);
      return StudentContactRef(
        id: s.id,
        name: s.name,
        scheduleName: s.scheduleId == null
            ? 'بدون ميعاد'
            : (scheduleNames[s.scheduleId!] ?? ''),
        isActive: s.isActive,
        phone: phone,
      );
    }).toList();

    return ConsecutiveAbsenceCalculator.computeAlerts(
      students: refs,
      sessions: sessions.map(AttendanceMapper.sessionFromRow).toList(),
      records: records.map(AttendanceMapper.recordFromRow).toList(),
      threshold: threshold,
    );
  }
}
