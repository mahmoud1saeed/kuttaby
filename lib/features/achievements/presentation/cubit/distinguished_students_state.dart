import 'package:equatable/equatable.dart';

import '../../domain/entities/achievement_type.dart';
import '../../domain/entities/distinguished_student.dart';

enum DistinguishedStudentsStatus { initial, loading, loaded, error }

class DistinguishedStudentsState extends Equatable {
  const DistinguishedStudentsState({
    this.status = DistinguishedStudentsStatus.initial,
    this.students = const [],
    this.availableRiwayahs = const [],
    this.selectedType,
    this.selectedRiwayah,
    this.errorMessage,
  });

  final DistinguishedStudentsStatus status;
  final List<DistinguishedStudent> students;
  final List<String> availableRiwayahs;
  final AchievementType? selectedType;
  final String? selectedRiwayah;
  final String? errorMessage;

  DistinguishedStudentsState copyWith({
    DistinguishedStudentsStatus? status,
    List<DistinguishedStudent>? students,
    List<String>? availableRiwayahs,
    AchievementType? selectedType,
    bool clearType = false,
    String? selectedRiwayah,
    bool clearRiwayah = false,
    String? errorMessage,
    bool clearError = false,
  }) => DistinguishedStudentsState(
    status: status ?? this.status,
    students: students ?? this.students,
    availableRiwayahs: availableRiwayahs ?? this.availableRiwayahs,
    selectedType: clearType ? null : (selectedType ?? this.selectedType),
    selectedRiwayah: clearRiwayah
        ? null
        : (selectedRiwayah ?? this.selectedRiwayah),
    errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
  );

  @override
  List<Object?> get props => [
    status,
    students,
    availableRiwayahs,
    selectedType,
    selectedRiwayah,
    errorMessage,
  ];
}
