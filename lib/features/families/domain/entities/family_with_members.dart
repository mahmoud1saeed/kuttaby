import 'package:equatable/equatable.dart';

import 'family.dart';

class FamilyMember extends Equatable {
  const FamilyMember({
    required this.studentId,
    required this.studentName,
    required this.scheduleId,
    required this.scheduleName,
    required this.isActive,
    this.phone,
  });

  final int studentId;
  final String studentName;
  final int scheduleId;
  final String scheduleName;
  final bool isActive;
  final String? phone;

  @override
  List<Object?> get props => [
    studentId,
    studentName,
    scheduleId,
    scheduleName,
    isActive,
    phone,
  ];
}

class FamilyWithMembers extends Equatable {
  const FamilyWithMembers({required this.family, required this.members});

  final Family family;
  final List<FamilyMember> members;

  int get activeMemberCount => members.where((m) => m.isActive).length;

  @override
  List<Object?> get props => [family, members];
}
