import 'package:equatable/equatable.dart';

import '../../domain/entities/student_attendance_summary.dart';

enum StudentAttendanceStatus { initial, loading, loaded, error }

class StudentAttendanceState extends Equatable {
  const StudentAttendanceState({
    this.status = StudentAttendanceStatus.initial,
    this.monthYear = '',
    this.summary,
    this.errorMessage,
  });

  final StudentAttendanceStatus status;
  final String monthYear;
  final StudentAttendanceSummary? summary;
  final String? errorMessage;

  StudentAttendanceState copyWith({
    StudentAttendanceStatus? status,
    String? monthYear,
    StudentAttendanceSummary? summary,
    String? errorMessage,
    bool clearError = false,
  }) {
    return StudentAttendanceState(
      status: status ?? this.status,
      monthYear: monthYear ?? this.monthYear,
      summary: summary ?? this.summary,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, monthYear, summary, errorMessage];
}
