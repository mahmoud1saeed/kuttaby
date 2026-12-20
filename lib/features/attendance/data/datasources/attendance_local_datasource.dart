import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/attendance_records_dao.dart';
import '../../../../core/database/daos/families_dao.dart';
import '../../../../core/database/daos/schedules_dao.dart';
import '../../../../core/database/daos/sessions_dao.dart';
import '../../../../core/database/daos/students_dao.dart';
import '../../domain/entities/attendance_enums.dart';
import '../mappers/attendance_mapper.dart';

class AttendanceLocalDataSource {
  const AttendanceLocalDataSource({
    required AppDatabase database,
    required this._sessionsDao,
    required this._recordsDao,
    required this._studentsDao,
    required this._schedulesDao,
    required this._familiesDao,
  }) : _db = database;

  final AppDatabase _db;
  final SessionsDao _sessionsDao;
  final AttendanceRecordsDao _recordsDao;
  final StudentsDao _studentsDao;
  final SchedulesDao _schedulesDao;
  final FamiliesDao _familiesDao;

  Future<ScheduleRow?> getScheduleById(int id) =>
      _schedulesDao.getScheduleById(id);

  Future<List<ScheduleRow>> getAllSchedules() =>
      _schedulesDao.getAllSchedules();

  Future<List<FamilyRow>> getAllFamilies() => _familiesDao.getAllFamilies();

  Future<List<StudentRow>> getAllStudents() => _studentsDao.getStudents();

  Future<List<StudentRow>> getStudentsInSchedule(int scheduleId) =>
      _studentsDao.getStudents(scheduleId: scheduleId);

  Future<SessionRow?> getSessionByScheduleAndDate(
    int scheduleId,
    String date,
  ) => _sessionsDao.getSessionByScheduleAndDate(scheduleId, date);

  Future<List<SessionRow>> getSessionsForSchedule(
    int scheduleId, {
    String? monthYear,
  }) => _sessionsDao.getSessionsForSchedule(scheduleId, monthYear: monthYear);

  Future<List<SessionRow>> getAllSessions() => _sessionsDao.getAllSessions();

  Future<List<AttendanceRecordRow>> getRecordsForSession(int sessionId) =>
      _recordsDao.getRecordsForSession(sessionId);

  Future<List<AttendanceRecordRow>> getRecordsForStudentInMonth(
    int studentId,
    String monthYear,
  ) => _recordsDao.getRecordsForStudentInMonth(studentId, monthYear);

  Future<List<AttendanceRecordRow>> getAllRecords() =>
      _recordsDao.getAllRecords();

  Future<SessionRow> saveSessionAttendance({
    required int scheduleId,
    required String date,
    required Map<int, AttendanceStatus> statusesByStudentId,
  }) {
    return _db.transaction(() async {
      final session = await _getOrCreateSession(
        scheduleId: scheduleId,
        date: date,
        status: SessionStatus.held,
      );
      for (final entry in statusesByStudentId.entries) {
        await _recordsDao.upsertRecordForSession(
          AttendanceMapper.toRecordCompanion(
            studentId: entry.key,
            scheduleId: scheduleId,
            sessionId: session.id,
            date: date,
            status: entry.value,
          ),
        );
      }
      return session;
    });
  }

  Future<SessionRow> setSessionStatus({
    required int scheduleId,
    required String date,
    required SessionStatus status,
    String? cancellationReason,
  }) {
    return _db.transaction(() async {
      return _getOrCreateSession(
        scheduleId: scheduleId,
        date: date,
        status: status,
        cancellationReason: cancellationReason,
      );
    });
  }

  Future<SessionRow> _getOrCreateSession({
    required int scheduleId,
    required String date,
    required SessionStatus status,
    String? cancellationReason,
  }) async {
    final existing = await _sessionsDao.getSessionByScheduleAndDate(
      scheduleId,
      date,
    );
    if (existing != null) {
      await _sessionsDao.updateSessionStatus(
        sessionId: existing.id,
        status: status.dbValue,
        cancellationReason: status == SessionStatus.canceled
            ? cancellationReason
            : null,
      );
      return (await _sessionsDao.getSessionById(existing.id))!;
    }
    final newId = await _sessionsDao.insertSession(
      SessionsTableCompanion.insert(
        scheduleId: scheduleId,
        date: date,
        status: Value(status.dbValue),
        cancellationReason: Value(
          status == SessionStatus.canceled ? cancellationReason : null,
        ),
      ),
    );
    return (await _sessionsDao.getSessionById(newId))!;
  }
}
