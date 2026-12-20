import 'package:equatable/equatable.dart';

import '../../../families/domain/entities/family_with_members.dart';
import '../../../schedules/domain/entities/schedule.dart';
import '../../domain/entities/student_profile.dart';

enum StudentProfileStatus { initial, loading, loaded, error }

class StudentProfileState extends Equatable {
  const StudentProfileState({
    this.status = StudentProfileStatus.initial,
    this.profile,
    this.schedules = const [],
    this.families = const [],
    this.errorMessage,
  });

  final StudentProfileStatus status;
  final StudentProfile? profile;
  final List<Schedule> schedules;
  final List<FamilyWithMembers> families;
  final String? errorMessage;

  StudentProfileState copyWith({
    StudentProfileStatus? status,
    StudentProfile? profile,
    List<Schedule>? schedules,
    List<FamilyWithMembers>? families,
    String? errorMessage,
    bool clearError = false,
  }) {
    return StudentProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      schedules: schedules ?? this.schedules,
      families: families ?? this.families,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    status,
    profile,
    schedules,
    families,
    errorMessage,
  ];
}
