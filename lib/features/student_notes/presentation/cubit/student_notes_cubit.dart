import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/note_category.dart';
import '../../domain/entities/student_note.dart';
import '../../domain/usecases/create_student_note_usecase.dart';
import '../../domain/usecases/delete_student_note_usecase.dart';
import '../../domain/usecases/get_student_notes_usecase.dart';
import '../../domain/usecases/update_student_note_usecase.dart';
import 'student_notes_state.dart';

class StudentNotesCubit extends Cubit<StudentNotesState> {
  StudentNotesCubit({
    required this._getStudentNotes,
    required this._createStudentNote,
    required this._updateStudentNote,
    required this._deleteStudentNote,
  }) : super(const StudentNotesState());

  final GetStudentNotesUseCase _getStudentNotes;
  final CreateStudentNoteUseCase _createStudentNote;
  final UpdateStudentNoteUseCase _updateStudentNote;
  final DeleteStudentNoteUseCase _deleteStudentNote;

  Future<void> loadNotes(int studentId) async {
    emit(state.copyWith(status: StudentNotesStatus.loading, clearError: true));
    final result = await _getStudentNotes(studentId);
    result.fold(
      onSuccess: (notes) =>
          emit(state.copyWith(status: StudentNotesStatus.loaded, notes: notes)),
      onFailure: (failure) => emit(
        state.copyWith(
          status: StudentNotesStatus.error,
          errorMessage: failure.message,
        ),
      ),
    );
  }

  Future<String?> addNote({
    required int studentId,
    required String content,
    required NoteCategory category,
  }) async {
    final result = await _createStudentNote(
      studentId: studentId,
      content: content,
      category: category,
    );
    return result.fold(
      onSuccess: (_) async {
        await loadNotes(studentId);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> updateNote(StudentNote note) async {
    final result = await _updateStudentNote(note);
    return result.fold(
      onSuccess: (_) async {
        await loadNotes(note.studentId);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }

  Future<String?> deleteNote({
    required int studentId,
    required int noteId,
  }) async {
    final result = await _deleteStudentNote(noteId);
    return result.fold(
      onSuccess: (_) async {
        await loadNotes(studentId);
        return null;
      },
      onFailure: (failure) async => failure.message,
    );
  }
}
