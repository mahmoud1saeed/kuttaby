import 'package:equatable/equatable.dart';

import '../../domain/entities/attendance_enums.dart';
import '../../domain/entities/session_attendance_detail.dart';

enum AttendanceLoadStatus { initial, loading, loaded, saving, saved, error }

class AttendanceState extends Equatable {
  const AttendanceState({
    this.status = AttendanceLoadStatus.initial,
    this.scheduleId = 0,
    this.date = '',
    this.detail,
    this.draftStatuses = const {},
    this.errorMessage,
    this.feedbackMessage,
  });

  final AttendanceLoadStatus status;
  final int scheduleId;
  final String date;
  final SessionAttendanceDetail? detail;
  final Map<int, AttendanceStatus> draftStatuses;
  final String? errorMessage;
  final String? feedbackMessage;

  int get presentCount =>
      draftStatuses.values.where((s) => s == AttendanceStatus.present).length;

  int get absentCount =>
      draftStatuses.values.where((s) => s == AttendanceStatus.absent).length;

  int get excusedCount =>
      draftStatuses.values.where((s) => s == AttendanceStatus.excused).length;

  AttendanceState copyWith({
    AttendanceLoadStatus? status,
    int? scheduleId,
    String? date,
    SessionAttendanceDetail? detail,
    Map<int, AttendanceStatus>? draftStatuses,
    String? errorMessage,
    String? feedbackMessage,
    bool clearError = false,
    bool clearFeedback = false,
  }) {
    return AttendanceState(
      status: status ?? this.status,
      scheduleId: scheduleId ?? this.scheduleId,
      date: date ?? this.date,
      detail: detail ?? this.detail,
      draftStatuses: draftStatuses ?? this.draftStatuses,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      feedbackMessage: clearFeedback
          ? null
          : (feedbackMessage ?? this.feedbackMessage),
    );
  }

  @override
  List<Object?> get props => [
    status,
    scheduleId,
    date,
    detail,
    draftStatuses,
    errorMessage,
    feedbackMessage,
  ];
}
