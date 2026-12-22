import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/families_dao.dart';
import '../../../../core/database/daos/monthly_payments_dao.dart';
import '../../../../core/database/daos/payment_plans_dao.dart';
import '../../../../core/database/daos/schedules_dao.dart';
import '../../../../core/database/daos/students_dao.dart';
import '../../domain/entities/student.dart';
import '../mappers/student_billing_sync.dart';

class StudentsLocalDataSource {
  const StudentsLocalDataSource(
    this._studentsDao,
    this._schedulesDao,
    this._familiesDao, [
    this._paymentsDao,
    this._plansDao,
  ]);

  final StudentsDao _studentsDao;
  final SchedulesDao _schedulesDao;
  final FamiliesDao _familiesDao;
  final MonthlyPaymentsDao? _paymentsDao;
  final PaymentPlansDao? _plansDao;

  Future<List<StudentRow>> getStudents({
    String? query,
    int? scheduleId,
    bool? isActive,
  }) {
    return _studentsDao.getStudents(
      query: query,
      scheduleId: scheduleId,
      isActive: isActive,
    );
  }

  Future<StudentRow?> getStudentById(int id) => _studentsDao.getStudentById(id);

  Future<
    ({
      StudentRow? student,
      ScheduleRow? schedule,
      FamilyRow? family,
      List<StudentRow> siblings,
    })
  >
  getStudentProfileRows(int studentId) async {
    final row = await _studentsDao.getStudentById(studentId);
    if (row == null) {
      return (
        student: null,
        schedule: null,
        family: null,
        siblings: const <StudentRow>[],
      );
    }
    final schedule = row.scheduleId == null
        ? null
        : await _schedulesDao.getScheduleById(row.scheduleId!);
    final family = row.familyId == null
        ? null
        : await _familiesDao.getFamilyById(row.familyId!);
    final siblings = row.familyId == null
        ? const <StudentRow>[]
        : await _studentsDao.getSiblings(
            familyId: row.familyId!,
            excludeStudentId: row.id,
          );
    return (
      student: row,
      schedule: schedule,
      family: family,
      siblings: siblings,
    );
  }

  Future<ScheduleRow?> getScheduleById(int id) {
    return _schedulesDao.getScheduleById(id);
  }

  Future<FamilyRow?> getFamilyById(int id) => _familiesDao.getFamilyById(id);

  Future<List<StudentRow>> getSiblings({
    required int familyId,
    required int excludeStudentId,
  }) {
    return _studentsDao.getSiblings(
      familyId: familyId,
      excludeStudentId: excludeStudentId,
    );
  }

  Future<int> insertStudent(StudentsTableCompanion entry) {
    return _studentsDao.insertStudent(entry);
  }

  Future<bool> updateStudent(StudentsTableCompanion entry) {
    return _studentsDao.updateStudent(entry);
  }

  Future<bool> updateStudentAndSyncCurrentBill(
    StudentsTableCompanion entry,
    Student student,
  ) async {
    final previous = await _studentsDao.getStudentById(student.id);
    final ok = await _studentsDao.updateStudent(entry);
    final paymentsDao = _paymentsDao;
    final plansDao = _plansDao;
    if (ok && previous != null && paymentsDao != null && plansDao != null) {
      await StudentBillingSync.syncCurrentMonth(
        previous: previous,
        updated: student,
        paymentsDao: paymentsDao,
        plansDao: plansDao,
        familiesDao: _familiesDao,
        studentsDao: _studentsDao,
      );
    }
    return ok;
  }

  Future<int> transferStudentSchedule({
    required int studentId,
    required int? newScheduleId,
  }) {
    return _studentsDao.transferStudentSchedule(
      studentId: studentId,
      newScheduleId: newScheduleId,
    );
  }

  Future<int> archiveStudent(int studentId, DateTime archivedAt) {
    return _studentsDao.archiveStudent(studentId, archivedAt);
  }

  Future<int> restoreStudent(int studentId) {
    return _studentsDao.restoreStudent(studentId);
  }

  Future<int> deleteStudent(int studentId) {
    return _studentsDao.deleteStudent(studentId);
  }
}
