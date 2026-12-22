import '../../../../core/database/app_database.dart';
import '../../domain/entities/absence_alert.dart';
import '../../domain/services/consecutive_absence_calculator.dart';
import 'attendance_mapper.dart';

abstract final class AbsenceAlertsBuilder {
  static List<AbsenceAlert> build({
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
