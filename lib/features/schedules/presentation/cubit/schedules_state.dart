import 'package:equatable/equatable.dart';

import '../../domain/entities/schedule.dart';

enum SchedulesStatus { initial, loading, loaded, error }

class SchedulesState extends Equatable {
  const SchedulesState({
    this.status = SchedulesStatus.initial,
    this.schedules = const [],
    this.errorMessage,
  });

  final SchedulesStatus status;
  final List<Schedule> schedules;
  final String? errorMessage;

  SchedulesState copyWith({
    SchedulesStatus? status,
    List<Schedule>? schedules,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SchedulesState(
      status: status ?? this.status,
      schedules: schedules ?? this.schedules,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, schedules, errorMessage];
}
