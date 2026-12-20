import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/student_notes_dao.dart';

class StudentNotesLocalDataSource {
  const StudentNotesLocalDataSource(this._dao);

  final StudentNotesDao _dao;

  Future<List<StudentNoteRow>> getNotesForStudent(int studentId) {
    return _dao.getNotesForStudent(studentId);
  }

  Future<List<StudentNoteRow>> getLatestNotes({int limit = 5}) {
    return _dao.getLatestNotes(limit: limit);
  }

  Future<StudentNoteRow?> getNoteById(int id) => _dao.getNoteById(id);

  Future<int> insertNote(StudentNotesTableCompanion entry) {
    return _dao.insertNote(entry);
  }

  Future<bool> updateNote(StudentNotesTableCompanion entry) {
    return _dao.updateNote(entry);
  }

  Future<int> deleteNote(int id) => _dao.deleteNote(id);
}
