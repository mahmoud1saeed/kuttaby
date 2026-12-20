import 'package:equatable/equatable.dart';

import '../../../families/domain/entities/family.dart';
import 'student.dart';

class StudentProfile extends Equatable {
  const StudentProfile({
    required this.student,
    required this.scheduleName,
    this.family,
    this.siblings = const [],
  });

  final Student student;
  final String scheduleName;
  final Family? family;
  final List<Student> siblings;

  @override
  List<Object?> get props => [student, scheduleName, family, siblings];
}
