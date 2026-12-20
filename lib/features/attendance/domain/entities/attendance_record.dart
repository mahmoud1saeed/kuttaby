import 'package:equatable/equatable.dart';

import 'attendance_enums.dart';

class AttendanceRecord extends Equatable {
  const AttendanceRecord({
    required this.id,
    required this.studentId,
    required this.scheduleId,
    required this.sessionId,
    required this.date,
    this.status = AttendanceStatus.present,
  });

  final int id;
  final int studentId;
  final int scheduleId;
  final int sessionId;
  final String date;
  final AttendanceStatus status;

  @override
  List<Object?> get props => [
    id,
    studentId,
    scheduleId,
    sessionId,
    date,
    status,
  ];
}
