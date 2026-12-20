import '../../../../core/errors/failures.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/note_category.dart';
import '../../domain/entities/student_note.dart';
import '../../domain/repositories/student_notes_repository.dart';
import '../datasources/student_notes_local_datasource.dart';
import '../mappers/student_note_mapper.dart';

class StudentNotesRepositoryImpl implements StudentNotesRepository {
  const StudentNotesRepositoryImpl(this._localDataSource);

  final StudentNotesLocalDataSource _localDataSource;

  @override
  Future<Result<List<StudentNote>>> getNotesForStudent(int studentId) async {
    try {
      final rows = await _localDataSource.getNotesForStudent(studentId);
      return Success(rows.map(StudentNoteMapper.toEntity).toList());
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل ملاحظات الطالب'));
    }
  }

  @override
  Future<Result<List<StudentNote>>> getLatestNotes({int limit = 5}) async {
    try {
      final rows = await _localDataSource.getLatestNotes(limit: limit);
      return Success(rows.map(StudentNoteMapper.toEntity).toList());
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحميل أحدث الملاحظات'));
    }
  }

  @override
  Future<Result<StudentNote>> createNote({
    required int studentId,
    required String content,
    NoteCategory category = NoteCategory.general,
  }) async {
    try {
      final now = DateTime.now();
      final id = await _localDataSource.insertNote(
        StudentNoteMapper.toInsertCompanion(
          studentId: studentId,
          content: content,
          category: category,
          now: now,
        ),
      );
      final row = await _localDataSource.getNoteById(id);
      if (row == null) {
        return const Err(DatabaseFailure('تعذر قراءة الملاحظة بعد حفظها'));
      }
      return Success(StudentNoteMapper.toEntity(row));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر إضافة الملاحظة'));
    }
  }

  @override
  Future<Result<StudentNote>> updateNote(StudentNote note) async {
    try {
      final now = DateTime.now();
      final ok = await _localDataSource.updateNote(
        StudentNoteMapper.toUpdateCompanion(note, now),
      );
      if (!ok) {
        return const Err(NotFoundFailure('الملاحظة غير موجودة'));
      }
      return Success(note.copyWith(updatedAt: now));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر تحديث الملاحظة'));
    }
  }

  @override
  Future<Result<void>> deleteNote(int noteId) async {
    try {
      final count = await _localDataSource.deleteNote(noteId);
      if (count == 0) {
        return const Err(NotFoundFailure('الملاحظة غير موجودة'));
      }
      return const Success(null);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر حذف الملاحظة'));
    }
  }
}
