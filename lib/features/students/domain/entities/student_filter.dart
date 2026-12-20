import 'package:equatable/equatable.dart';

class StudentFilter extends Equatable {
  const StudentFilter({this.query = '', this.scheduleId, this.isActive = true});

  final String query;
  final int? scheduleId;

  /// `true` = active only, `false` = archived only, `null` = all students.
  final bool? isActive;

  StudentFilter copyWith({
    String? query,
    int? scheduleId,
    bool clearSchedule = false,
    bool? isActive,
    bool clearActive = false,
  }) {
    return StudentFilter(
      query: query ?? this.query,
      scheduleId: clearSchedule ? null : (scheduleId ?? this.scheduleId),
      isActive: clearActive ? null : (isActive ?? this.isActive),
    );
  }

  @override
  List<Object?> get props => [query, scheduleId, isActive];
}
