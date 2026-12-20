import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/attendance_enums.dart';
import '../../domain/entities/attendance_record.dart';
import '../../domain/entities/session_entity.dart';

abstract final class AttendanceMapper {
  static SessionEntity sessionFromRow(SessionRow row) {
    return SessionEntity(
      id: row.id,
      scheduleId: row.scheduleId,
      date: row.date,
      status: SessionStatus.fromDb(row.status),
      cancellationReason: row.cancellationReason,
    );
  }

  static AttendanceRecord recordFromRow(AttendanceRecordRow row) {
    return AttendanceRecord(
      id: row.id,
      studentId: row.studentId,
      scheduleId: row.scheduleId,
      sessionId: row.sessionId,
      date: row.date,
      status: AttendanceStatus.fromDb(row.status),
    );
  }

  static AttendanceRecordsTableCompanion toRecordCompanion({
    required int studentId,
    required int scheduleId,
    required int sessionId,
    required String date,
    required AttendanceStatus status,
  }) {
    return AttendanceRecordsTableCompanion.insert(
      studentId: studentId,
      scheduleId: scheduleId,
      sessionId: sessionId,
      date: date,
      status: Value(status.dbValue),
    );
  }
}
