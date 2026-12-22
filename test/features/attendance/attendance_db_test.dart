import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/database/app_database.dart';
import 'package:kuttaby/features/attendance/data/datasources/attendance_local_datasource.dart';
import 'package:kuttaby/features/attendance/data/repositories/attendance_repository_impl.dart';
import 'package:kuttaby/features/attendance/domain/entities/attendance_enums.dart';

void main() {
  late AppDatabase db;
  late AttendanceRepositoryImpl repo;
  late int scheduleId, s1, s2;

  Future<void> save(String d, Map<int, AttendanceStatus> statuses) =>
      repo.saveSessionAttendance(
        scheduleId: scheduleId,
        date: d,
        statusesByStudentId: statuses,
      );

  Future<int> addStudent(String name, DateTime created, {int? famId}) =>
      db.studentsDao.insertStudent(
        StudentsTableCompanion.insert(
          name: name,
          scheduleId: Value(scheduleId),
          familyId: Value(famId),
          createdAt: Value(created),
        ),
      );

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = AttendanceRepositoryImpl(
      AttendanceLocalDataSource(
        database: db,
        sessionsDao: db.sessionsDao,
        recordsDao: db.attendanceRecordsDao,
        studentsDao: db.studentsDao,
        schedulesDao: db.schedulesDao,
        familiesDao: db.familiesDao,
      ),
    );
    scheduleId = await db.schedulesDao.insertSchedule(
      SchedulesTableCompanion.insert(
        name: 'صباحي',
        category: 'boys',
        days: 'السبت',
        startTime: '08:00',
        endTime: '10:00',
      ),
    );
    final familyId = await db.familiesDao.insertFamily(
      FamiliesTableCompanion.insert(
        parentName: 'أبو عمر',
        parentPhone: '01234567890',
      ),
    );
    s1 = await addStudent('عمر', DateTime(2026, 12, 1), famId: familyId);
    s2 = await addStudent('خالد', DateTime(2026, 12, 1));
  });

  tearDown(() async => db.close());

  test(
    'defaults active students to present, saves, and edits past session',
    () async {
      final initial = (await repo.getSessionAttendance(
        scheduleId: scheduleId,
        date: '2026-12-01',
      )).dataOrNull!;
      expect(
        initial.entries.every((e) => e.status == AttendanceStatus.present),
        isTrue,
      );

      await save('2026-12-01', {
        s1: AttendanceStatus.absent,
        s2: AttendanceStatus.present,
      });

      // Edit past session without duplicating session/records.
      await save('2026-12-01', {
        s1: AttendanceStatus.excused,
        s2: AttendanceStatus.present,
      });

      final updated = (await repo.getSessionAttendance(
        scheduleId: scheduleId,
        date: '2026-12-01',
      )).dataOrNull!;
      expect(
        updated.entries.firstWhere((e) => e.studentId == s1).status,
        AttendanceStatus.excused,
      );
      expect(await db.sessionsDao.getAllSessions(), hasLength(1));
    },
  );

  test('canceled sessions excluded from alerts and monthly summary', () async {
    for (final date in ['2026-12-01', '2026-12-02', '2026-12-03']) {
      await save(date, {
        s1: AttendanceStatus.absent,
        s2: AttendanceStatus.present,
      });
    }

    var alerts = (await repo.getAbsenceAlerts(threshold: 3)).dataOrNull!;
    expect(alerts, hasLength(1));
    expect(alerts.single.studentId, s1);
    expect(alerts.single.phone, '01234567890'); // fallback to family phone

    await repo.markSessionCanceled(
      scheduleId: scheduleId,
      date: '2026-12-02',
      reason: 'إجازة رسمية',
    );

    alerts = (await repo.getAbsenceAlerts(threshold: 3)).dataOrNull!;
    expect(alerts, isEmpty);

    final summary = (await repo.getStudentMonthlyAttendance(
      studentId: s1,
      monthYear: '2026-12',
    )).dataOrNull!;
    expect(summary.absentCount, 2);
  });

  test('filters by join date unless a record already exists', () async {
    final s3 = await addStudent('يوسف', DateTime(2026, 12, 10));
    Future<Iterable<int>> idsOn(String d) async =>
        (await repo.getSessionAttendance(
          scheduleId: scheduleId,
          date: d,
        )).dataOrNull!.entries.map((e) => e.studentId);
    expect(await idsOn('2026-12-05'), unorderedEquals([s1, s2]));
    expect(await idsOn('2026-12-10'), unorderedEquals([s1, s2, s3]));
    await save('2026-12-05', {s3: AttendanceStatus.present});
    expect(await idsOn('2026-12-05'), unorderedEquals([s1, s2, s3]));
  });
}
