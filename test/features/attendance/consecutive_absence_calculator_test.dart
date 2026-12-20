import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/features/attendance/domain/entities/attendance_enums.dart';
import 'package:kuttaby/features/attendance/domain/entities/attendance_record.dart';
import 'package:kuttaby/features/attendance/domain/entities/session_entity.dart';
import 'package:kuttaby/features/attendance/domain/services/consecutive_absence_calculator.dart';

void main() {
  const activeStudent = StudentContactRef(
    id: 1,
    name: 'عمر',
    scheduleName: 'صباحي',
    isActive: true,
    phone: '01000000000',
  );
  const archivedStudent = StudentContactRef(
    id: 2,
    name: 'مؤرشف',
    scheduleName: 'صباحي',
    isActive: false,
    phone: '01100000000',
  );

  SessionEntity session(int id, String date, {bool canceled = false}) =>
      SessionEntity(
        id: id,
        scheduleId: 1,
        date: date,
        status: canceled ? SessionStatus.canceled : SessionStatus.held,
      );

  AttendanceRecord rec(
    int id,
    int studentId,
    int sessionId,
    String date,
    AttendanceStatus status,
  ) => AttendanceRecord(
    id: id,
    studentId: studentId,
    scheduleId: 1,
    sessionId: sessionId,
    date: date,
    status: status,
  );

  test('excludes canceled sessions from consecutive absence streak', () {
    final sessions = [
      session(1, '2026-12-01'),
      session(2, '2026-12-02'),
      session(3, '2026-12-03', canceled: true),
      session(4, '2026-12-04'),
    ];
    final records = [
      rec(1, 1, 1, '2026-12-01', AttendanceStatus.absent),
      rec(2, 1, 2, '2026-12-02', AttendanceStatus.absent),
      rec(3, 1, 3, '2026-12-03', AttendanceStatus.present), // canceled session
      rec(4, 1, 4, '2026-12-04', AttendanceStatus.absent),
    ];

    final alerts = ConsecutiveAbsenceCalculator.computeAlerts(
      students: const [activeStudent, archivedStudent],
      sessions: sessions,
      records: records,
      threshold: 3,
    );

    expect(alerts, hasLength(1));
    expect(alerts.single.studentId, 1);
    expect(alerts.single.consecutiveAbsences, 3);
    expect(alerts.single.lastAbsentDate, '2026-12-04');
  });

  test('present or excused record breaks streak and archived are ignored', () {
    final sessions = [
      session(1, '2026-12-01'),
      session(2, '2026-12-02'),
      session(3, '2026-12-03'),
    ];
    final records = [
      rec(1, 1, 1, '2026-12-01', AttendanceStatus.absent),
      rec(2, 1, 2, '2026-12-02', AttendanceStatus.excused),
      rec(3, 1, 3, '2026-12-03', AttendanceStatus.absent),
      rec(4, 2, 1, '2026-12-01', AttendanceStatus.absent),
      rec(5, 2, 2, '2026-12-02', AttendanceStatus.absent),
      rec(6, 2, 3, '2026-12-03', AttendanceStatus.absent),
    ];

    final alerts = ConsecutiveAbsenceCalculator.computeAlerts(
      students: const [activeStudent, archivedStudent],
      sessions: sessions,
      records: records,
      threshold: 2,
    );
    expect(alerts, isEmpty);
  });
}
