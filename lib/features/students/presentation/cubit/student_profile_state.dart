import 'package:equatable/equatable.dart';

import '../../../families/domain/entities/family_with_members.dart';
import '../../../payment_plans/domain/entities/payment_plan.dart';
import '../../../schedules/domain/entities/schedule.dart';
import '../../domain/entities/student_profile.dart';

enum StudentProfileStatus { initial, loading, loaded, error }

class StudentProfileState extends Equatable {
  const StudentProfileState({
    this.status = StudentProfileStatus.initial,
    this.profile,
    this.schedules = const [],
    this.families = const [],
    this.plans = const [],
    this.errorMessage,
  });

  final StudentProfileStatus status;
  final StudentProfile? profile;
  final List<Schedule> schedules;
  final List<FamilyWithMembers> families;
  final List<PaymentPlan> plans;
  final String? errorMessage;

  StudentProfileState copyWith({
    StudentProfileStatus? status,
    StudentProfile? profile,
    List<Schedule>? schedules,
    List<FamilyWithMembers>? families,
    List<PaymentPlan>? plans,
    String? errorMessage,
    bool clearError = false,
  }) => StudentProfileState(
    status: status ?? this.status,
    profile: profile ?? this.profile,
    schedules: schedules ?? this.schedules,
    families: families ?? this.families,
    plans: plans ?? this.plans,
    errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
  );

  @override
  List<Object?> get props => [
    status,
    profile,
    schedules,
    families,
    plans,
    errorMessage,
  ];
}
