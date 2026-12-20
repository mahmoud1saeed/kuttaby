import 'package:equatable/equatable.dart';

import '../../domain/entities/student_note.dart';

enum StudentNotesStatus { initial, loading, loaded, error }

class StudentNotesState extends Equatable {
  const StudentNotesState({
    this.status = StudentNotesStatus.initial,
    this.notes = const [],
    this.errorMessage,
  });

  final StudentNotesStatus status;
  final List<StudentNote> notes;
  final String? errorMessage;

  StudentNotesState copyWith({
    StudentNotesStatus? status,
    List<StudentNote>? notes,
    String? errorMessage,
    bool clearError = false,
  }) {
    return StudentNotesState(
      status: status ?? this.status,
      notes: notes ?? this.notes,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, notes, errorMessage];
}
