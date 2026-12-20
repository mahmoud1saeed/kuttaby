import 'package:equatable/equatable.dart';

import 'attendance_enums.dart';
import 'session_entity.dart';

class SessionAttendanceEntry extends Equatable {
  const SessionAttendanceEntry({
    required this.studentId,
    required this.studentName,
    required this.status,
    this.isActive = true,
  });

  final int studentId;
  final String studentName;
  final AttendanceStatus status;
  final bool isActive;

  SessionAttendanceEntry copyWith({AttendanceStatus? status}) {
    return SessionAttendanceEntry(
      studentId: studentId,
      studentName: studentName,
      status: status ?? this.status,
      isActive: isActive,
    );
  }

  @override
  List<Object?> get props => [studentId, studentName, status, isActive];
}

class SessionAttendanceDetail extends Equatable {
  const SessionAttendanceDetail({
    required this.scheduleId,
    required this.scheduleName,
    required this.date,
    required this.entries,
    this.session,
  });

  final int scheduleId;
  final String scheduleName;
  final String date;
  final SessionEntity? session;
  final List<SessionAttendanceEntry> entries;

  bool get isCanceled => session?.isCanceled ?? false;
  bool get hasSavedSession => session != null;

  @override
  List<Object?> get props => [scheduleId, scheduleName, date, session, entries];
}
