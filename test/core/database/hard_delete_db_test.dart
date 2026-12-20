import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/database/app_database.dart';

void main() {
  late AppDatabase db;
  late int scheduleId;
  late int planId;
  late int studentId;
  late int sessionId;
  late int paymentId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    scheduleId = await db.schedulesDao.insertSchedule(
      SchedulesTableCompanion.insert(
        name: 'صباحي',
        category: 'boys',
        days: 'السبت',
        startTime: '08:00',
        endTime: '10:00',
      ),
    );
    planId = await db.paymentPlansDao.insertPlan(
      PaymentPlansTableCompanion.insert(name: 'شهري', defaultAmount: 200),
    );
    studentId = await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'علي',
        scheduleId: Value(scheduleId),
        planId: Value(planId),
      ),
    );
    sessionId = await db
        .into(db.sessionsTable)
        .insert(
          SessionsTableCompanion.insert(
            scheduleId: scheduleId,
            date: '2026-12-01',
          ),
        );
    await db
        .into(db.attendanceRecordsTable)
        .insert(
          AttendanceRecordsTableCompanion.insert(
            studentId: studentId,
            scheduleId: scheduleId,
            sessionId: sessionId,
            date: '2026-12-01',
          ),
        );
    paymentId = await db
        .into(db.monthlyPaymentsTable)
        .insert(
          MonthlyPaymentsTableCompanion.insert(
            studentId: studentId,
            monthYear: '2026-12',
            baseAmount: 200,
            requiredAmount: 200,
          ),
        );
    await db
        .into(db.paymentTransactionsTable)
        .insert(
          PaymentTransactionsTableCompanion.insert(
            monthlyPaymentId: paymentId,
            amount: 100,
          ),
        );
    await db
        .into(db.studentNotesTable)
        .insert(
          StudentNotesTableCompanion.insert(
            studentId: studentId,
            content: 'ملاحظة',
          ),
        );
    await db
        .into(db.studentProgressTable)
        .insert(
          StudentProgressTableCompanion.insert(
            studentId: studentId,
            date: '2026-12-01',
          ),
        );
    await db
        .into(db.studentAchievementsTable)
        .insert(
          StudentAchievementsTableCompanion.insert(
            studentId: studentId,
            type: 'juz',
            achievedDate: '2026-12-01',
          ),
        );
  });

  tearDown(() async => db.close());

  test('deleteStudent removes all child rows without FK errors', () async {
    expect(await db.studentsDao.deleteStudent(studentId), 1);
    expect(await db.studentsDao.getStudentById(studentId), isNull);
    expect(await db.select(db.paymentTransactionsTable).get(), isEmpty);
    expect(await db.select(db.monthlyPaymentsTable).get(), isEmpty);
    expect(await db.select(db.attendanceRecordsTable).get(), isEmpty);
    expect(await db.select(db.studentNotesTable).get(), isEmpty);
    expect(await db.select(db.studentProgressTable).get(), isEmpty);
    expect(await db.select(db.studentAchievementsTable).get(), isEmpty);
    expect(await db.select(db.sessionsTable).get(), hasLength(1));
  });

  test(
    'deleteSchedule nulls student.scheduleId and removes sessions/attendance',
    () async {
      expect(await db.schedulesDao.deleteSchedule(scheduleId), 1);
      expect(await db.schedulesDao.getScheduleById(scheduleId), isNull);
      expect(await db.select(db.attendanceRecordsTable).get(), isEmpty);
      expect(await db.select(db.sessionsTable).get(), isEmpty);
      final student = await db.studentsDao.getStudentById(studentId);
      expect(student, isNotNull);
      expect(student!.scheduleId, isNull);
    },
  );

  test(
    'deletePaymentPlan nulls student.planId and preserves frozen bills',
    () async {
      expect(await db.paymentPlansDao.deletePaymentPlan(planId), 1);
      expect(await db.paymentPlansDao.getPlanById(planId), isNull);
      final student = await db.studentsDao.getStudentById(studentId);
      expect(student, isNotNull);
      expect(student!.planId, isNull);
      final bills = await db.select(db.monthlyPaymentsTable).get();
      expect(bills, hasLength(1));
      expect(bills.single.requiredAmount, 200);
    },
  );
}
