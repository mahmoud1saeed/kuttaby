import 'package:equatable/equatable.dart';

import 'attendance_enums.dart';
import 'attendance_record.dart';

class StudentAttendanceSummary extends Equatable {
  const StudentAttendanceSummary({
    required this.monthYear,
    required this.records,
  });

  final String monthYear;
  final List<AttendanceRecord> records;

  int get presentCount =>
      records.where((r) => r.status == AttendanceStatus.present).length;

  int get absentCount =>
      records.where((r) => r.status == AttendanceStatus.absent).length;

  int get excusedCount =>
      records.where((r) => r.status == AttendanceStatus.excused).length;

  @override
  List<Object?> get props => [monthYear, records];
}
