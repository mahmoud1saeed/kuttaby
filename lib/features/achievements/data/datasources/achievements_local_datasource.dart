import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/schedules_dao.dart';
import '../../../../core/database/daos/student_achievements_dao.dart';
import '../../../../core/database/daos/students_dao.dart';

class AchievementsLocalDataSource {
  const AchievementsLocalDataSource(
    this._achievementsDao,
    this._studentsDao,
    this._schedulesDao,
  );

  final StudentAchievementsDao _achievementsDao;
  final StudentsDao _studentsDao;
  final SchedulesDao _schedulesDao;

  Future<List<StudentAchievementRow>> getAchievementsForStudent(int studentId) {
    return _achievementsDao.getAchievementsForStudent(studentId);
  }

  Future<List<StudentAchievementRow>> getAllAchievements({
    String? type,
    String? riwayah,
  }) {
    return _achievementsDao.getAllAchievements(type: type, riwayah: riwayah);
  }

  Future<StudentAchievementRow?> getAchievementById(int id) {
    return _achievementsDao.getAchievementById(id);
  }

  Future<List<StudentRow>> getAllStudents() => _studentsDao.getStudents();

  Future<List<ScheduleRow>> getAllSchedules() {
    return _schedulesDao.getAllSchedules();
  }

  Future<int> insertAchievement(StudentAchievementsTableCompanion entry) {
    return _achievementsDao.insertAchievement(entry);
  }

  Future<bool> updateAchievement(StudentAchievementsTableCompanion entry) {
    return _achievementsDao.updateAchievement(entry);
  }

  Future<int> deleteAchievement(int id) {
    return _achievementsDao.deleteAchievement(id);
  }
}
