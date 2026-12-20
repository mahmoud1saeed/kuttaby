import 'package:equatable/equatable.dart';

class AbsenceAlert extends Equatable {
  const AbsenceAlert({
    required this.studentId,
    required this.studentName,
    required this.scheduleName,
    required this.consecutiveAbsences,
    required this.lastAbsentDate,
    this.phone,
  });

  final int studentId;
  final String studentName;
  final String scheduleName;
  final int consecutiveAbsences;
  final String lastAbsentDate;
  final String? phone;

  @override
  List<Object?> get props => [
    studentId,
    studentName,
    scheduleName,
    consecutiveAbsences,
    lastAbsentDate,
    phone,
  ];
}
