import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/schedules_dao.dart';

class SchedulesLocalDataSource {
  const SchedulesLocalDataSource(this._dao);

  final SchedulesDao _dao;

  Future<List<ScheduleRow>> getAllSchedules() => _dao.getAllSchedules();

  Future<List<ScheduleRow>> getActiveSchedules() => _dao.getActiveSchedules();

  Future<ScheduleRow?> getScheduleById(int id) => _dao.getScheduleById(id);

  Future<int> insertSchedule(SchedulesTableCompanion entry) {
    return _dao.insertSchedule(entry);
  }

  Future<bool> updateSchedule(SchedulesTableCompanion entry) {
    return _dao.updateSchedule(entry);
  }

  Future<int> setScheduleActive(int id, {required bool isActive}) {
    return _dao.setScheduleActive(id, isActive: isActive);
  }

  Future<int> deleteSchedule(int id) {
    return _dao.deleteSchedule(id);
  }
}
