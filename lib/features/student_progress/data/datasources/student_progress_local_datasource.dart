import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/student_progress_dao.dart';

class StudentProgressLocalDataSource {
  const StudentProgressLocalDataSource(this._dao);

  final StudentProgressDao _dao;

  Future<List<StudentProgressRow>> getProgressForStudent(int studentId) {
    return _dao.getProgressForStudent(studentId);
  }

  Future<int> insertProgress(StudentProgressTableCompanion entry) {
    return _dao.insertProgress(entry);
  }
}
