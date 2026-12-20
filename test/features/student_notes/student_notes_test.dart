import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/core/errors/result.dart';
import 'package:kuttaby/features/student_notes/domain/entities/note_category.dart';
import 'package:kuttaby/features/student_notes/domain/entities/student_note.dart';
import 'package:kuttaby/features/student_notes/domain/repositories/student_notes_repository.dart';
import 'package:kuttaby/features/student_notes/domain/usecases/create_student_note_usecase.dart';
import 'package:kuttaby/features/student_notes/domain/usecases/delete_student_note_usecase.dart';
import 'package:kuttaby/features/student_notes/domain/usecases/get_student_notes_usecase.dart';
import 'package:kuttaby/features/student_notes/domain/usecases/update_student_note_usecase.dart';
import 'package:kuttaby/features/student_notes/presentation/cubit/student_notes_cubit.dart';
import 'package:kuttaby/features/student_notes/presentation/cubit/student_notes_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockNotesRepo extends Mock implements StudentNotesRepository {}

void main() {
  late _MockNotesRepo repo;
  late GetStudentNotesUseCase getNotes;
  late CreateStudentNoteUseCase createNote;
  late UpdateStudentNoteUseCase updateNote;
  late DeleteStudentNoteUseCase deleteNote;

  final note = StudentNote(
    id: 1,
    studentId: 10,
    content: 'ممتاز في التسميع',
    category: NoteCategory.educational,
    createdAt: DateTime(2026, 1, 1),
    updatedAt: DateTime(2026, 1, 1),
  );

  setUp(() {
    repo = _MockNotesRepo();
    getNotes = GetStudentNotesUseCase(repo);
    createNote = CreateStudentNoteUseCase(repo);
    updateNote = UpdateStudentNoteUseCase(repo);
    deleteNote = DeleteStudentNoteUseCase(repo);
  });

  test('createNote rejects empty content', () async {
    final res = await createNote(studentId: 10, content: '   ');
    expect(res.failureOrNull, isA<ValidationFailure>());
  });

  blocTest<StudentNotesCubit, StudentNotesState>(
    'addNote saves and reloads notes',
    build: () {
      when(
        () => repo.createNote(
          studentId: 10,
          content: 'ممتاز في التسميع',
          category: NoteCategory.educational,
        ),
      ).thenAnswer((_) async => Success(note));
      when(() => repo.getNotesForStudent(10))
          .thenAnswer((_) async => Success([note]));
      return StudentNotesCubit(
        getStudentNotes: getNotes,
        createStudentNote: createNote,
        updateStudentNote: updateNote,
        deleteStudentNote: deleteNote,
      );
    },
    act: (cubit) => cubit.addNote(
      studentId: 10,
      content: 'ممتاز في التسميع',
      category: NoteCategory.educational,
    ),
    expect: () => [
      const StudentNotesState(status: StudentNotesStatus.loading),
      StudentNotesState(status: StudentNotesStatus.loaded, notes: [note]),
    ],
  );
}
