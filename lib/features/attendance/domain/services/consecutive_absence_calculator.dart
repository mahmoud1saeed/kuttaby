import '../entities/absence_alert.dart';
import '../entities/attendance_enums.dart';
import '../entities/attendance_record.dart';
import '../entities/session_entity.dart';

class StudentContactRef {
  const StudentContactRef({
    required this.id,
    required this.name,
    required this.scheduleName,
    required this.isActive,
    this.phone,
  });

  final int id;
  final String name;
  final String scheduleName;
  final bool isActive;
  final String? phone;
}

abstract final class ConsecutiveAbsenceCalculator {
  /// Counts consecutive unexcused absences from the most recent non-canceled
  /// session backwards for each active student. Canceled sessions are excluded.
  static List<AbsenceAlert> computeAlerts({
    required List<StudentContactRef> students,
    required List<SessionEntity> sessions,
    required List<AttendanceRecord> records,
    required int threshold,
  }) {
    if (threshold <= 0) return const [];

    final heldSessionIds = sessions
        .where((s) => !s.isCanceled)
        .map((s) => s.id)
        .toSet();

    final recordsByStudent = <int, List<AttendanceRecord>>{};
    for (final record in records) {
      if (!heldSessionIds.contains(record.sessionId)) continue;
      recordsByStudent.putIfAbsent(record.studentId, () => []).add(record);
    }

    final alerts = <AbsenceAlert>[];
    for (final student in students) {
      if (!student.isActive) continue;
      final studentRecords = recordsByStudent[student.id];
      if (studentRecords == null || studentRecords.isEmpty) continue;

      studentRecords.sort((a, b) {
        final dateCmp = b.date.compareTo(a.date);
        if (dateCmp != 0) return dateCmp;
        return b.sessionId.compareTo(a.sessionId);
      });

      var streak = 0;
      String? lastAbsentDate;
      for (final record in studentRecords) {
        if (record.status == AttendanceStatus.absent) {
          streak++;
          lastAbsentDate ??= record.date;
        } else {
          break;
        }
      }

      if (streak >= threshold && lastAbsentDate != null) {
        alerts.add(
          AbsenceAlert(
            studentId: student.id,
            studentName: student.name,
            scheduleName: student.scheduleName,
            consecutiveAbsences: streak,
            lastAbsentDate: lastAbsentDate,
            phone: student.phone,
          ),
        );
      }
    }

    alerts.sort((a, b) {
      final streakCmp = b.consecutiveAbsences.compareTo(a.consecutiveAbsences);
      if (streakCmp != 0) return streakCmp;
      return a.studentName.compareTo(b.studentName);
    });
    return alerts;
  }
}
