import 'package:equatable/equatable.dart';

import 'attendance_enums.dart';

class SessionEntity extends Equatable {
  const SessionEntity({
    required this.id,
    required this.scheduleId,
    required this.date,
    this.status = SessionStatus.held,
    this.cancellationReason,
  });

  final int id;
  final int scheduleId;
  final String date;
  final SessionStatus status;
  final String? cancellationReason;

  bool get isCanceled => status == SessionStatus.canceled;

  @override
  List<Object?> get props => [id, scheduleId, date, status, cancellationReason];
}
