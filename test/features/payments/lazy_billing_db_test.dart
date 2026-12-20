import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/database/app_database.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/core/utils/month_year_helper.dart';
import 'package:kuttaby/features/payments/data/datasources/payments_local_datasource.dart';
import 'package:kuttaby/features/payments/data/repositories/payments_repository_impl.dart';
import 'package:kuttaby/features/payments/domain/entities/payment_status.dart';
import 'package:kuttaby/features/students/data/datasources/students_local_datasource.dart';
import 'package:kuttaby/features/students/data/mappers/student_mapper.dart';
import 'package:kuttaby/features/students/data/repositories/students_repository_impl.dart';

void main() {
  late AppDatabase db;
  late PaymentsRepositoryImpl paymentsRepo;
  late StudentsRepositoryImpl studentsRepo;
  late int scheduleId;
  late int planId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    paymentsRepo = PaymentsRepositoryImpl(
      PaymentsLocalDataSource(
        db.monthlyPaymentsDao,
        db.paymentTransactionsDao,
        db.studentsDao,
        db.paymentPlansDao,
        db.schedulesDao,
        db.familiesDao,
      ),
    );
    studentsRepo = StudentsRepositoryImpl(
      StudentsLocalDataSource(
        db.studentsDao,
        db.schedulesDao,
        db.familiesDao,
        db.monthlyPaymentsDao,
        db.paymentPlansDao,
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
    planId = await db.paymentPlansDao.insertPlan(
      PaymentPlansTableCompanion.insert(name: 'شهري', defaultAmount: 200),
    );
  });

  tearDown(() async => db.close());

  test('lazy billing skips archived and freezes historical amounts', () async {
    await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'عمر',
        scheduleId: Value(scheduleId),
        planId: Value(planId),
        createdAt: Value(DateTime(2026, 12, 1)),
      ),
    );
    await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'مؤرشف',
        scheduleId: Value(scheduleId),
        planId: Value(planId),
        isActive: const Value(false),
        createdAt: Value(DateTime(2026, 12, 1)),
      ),
    );
    expect((await paymentsRepo.generateMonthBilling('2026-12')).dataOrNull, 1);

    await db.paymentPlansDao.updatePlan(
      PaymentPlansTableCompanion(
        id: Value(planId),
        name: const Value('شهري'),
        defaultAmount: const Value(350),
        isActive: const Value(true),
      ),
    );
    await paymentsRepo.generateMonthBilling('2026-12');
    final bills = (await paymentsRepo.getMonthPayments('2026-12')).dataOrNull!;
    expect(bills.single.payment.requiredAmount, 200);
  });

  test(
    'skips months before join month and bills join month or later',
    () async {
      await db.studentsDao.insertStudent(
        StudentsTableCompanion.insert(
          name: 'أحمد',
          scheduleId: Value(scheduleId),
          planId: Value(planId),
          createdAt: Value(DateTime(2026, 10, 15)),
        ),
      );

      expect(
        (await paymentsRepo.generateMonthBilling('2026-09')).dataOrNull,
        0,
      );
      expect(
        (await paymentsRepo.getMonthPayments('2026-09')).dataOrNull,
        isEmpty,
      );
      expect(
        (await paymentsRepo.generateMonthBilling('2026-10')).dataOrNull,
        1,
      );
      expect(
        (await paymentsRepo.getMonthPayments('2026-10')).dataOrNull,
        hasLength(1),
      );
      expect(
        (await paymentsRepo.generateMonthBilling('2026-11')).dataOrNull,
        1,
      );
      expect(
        (await paymentsRepo.getMonthPayments('2026-11')).dataOrNull,
        hasLength(1),
      );
    },
  );

  test('future-month auto-billing skips generation and returns 0', () async {
    await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'سالم',
        scheduleId: Value(scheduleId),
        planId: Value(planId),
        createdAt: Value(DateTime(2026, 1, 1)),
      ),
    );
    final futureMonth = MonthYearHelper.shift(MonthYearHelper.current(), 1);
    expect(
      (await paymentsRepo.generateMonthBilling(futureMonth)).dataOrNull,
      0,
    );
    expect(
      (await paymentsRepo.getMonthPayments(futureMonth)).dataOrNull,
      isEmpty,
    );
  });

  test('manual past-month bill bypasses join-month guard once', () async {
    final studentId = await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'يوسف',
        scheduleId: Value(scheduleId),
        planId: Value(planId),
        createdAt: Value(DateTime(2026, 11, 1)),
      ),
    );

    final created = await paymentsRepo.generateStudentMonthBill(
      studentId: studentId,
      monthYear: '2026-08',
    );
    expect(created.dataOrNull?.monthYear, '2026-08');
    expect(created.dataOrNull?.requiredAmount, 200);

    final duplicate = await paymentsRepo.generateStudentMonthBill(
      studentId: studentId,
      monthYear: '2026-08',
    );
    expect(duplicate.failureOrNull, isA<ConflictFailure>());
  });

  test('skips missing plan and syncs current month once assigned', () async {
    final currentMonth = MonthYearHelper.current();
    final studentId = await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'خالد',
        scheduleId: Value(scheduleId),
        createdAt: Value(DateTime(2026, 1, 1)),
      ),
    );

    expect(
      (await paymentsRepo.generateMonthBilling(currentMonth)).dataOrNull,
      0,
    );
    expect(
      (await paymentsRepo.getMonthPayments(currentMonth)).dataOrNull,
      isEmpty,
    );

    final row = (await db.studentsDao.getStudentById(studentId))!;
    await studentsRepo.updateStudent(
      StudentMapper.toEntity(row).copyWith(planId: planId),
    );

    final bills = (await paymentsRepo.getMonthPayments(currentMonth))
        .dataOrNull!;
    expect(bills, hasLength(1));
    expect(bills.single.payment.requiredAmount, 200);
    expect(bills.single.payment.status, PaymentStatus.unpaid);
  });

  test(
    'fixes stray zero full current bill on plan assign and leaves past alone',
    () async {
      final currentMonth = MonthYearHelper.current();
      final pastMonth = MonthYearHelper.shift(currentMonth, -1);
      final studentId = await db.studentsDao.insertStudent(
        StudentsTableCompanion.insert(
          name: 'زيد',
          scheduleId: Value(scheduleId),
          createdAt: Value(DateTime(2026, 1, 1)),
        ),
      );
      await db.monthlyPaymentsDao.insertPayment(
        MonthlyPaymentsTableCompanion.insert(
          studentId: studentId,
          monthYear: pastMonth,
          baseAmount: 0,
          requiredAmount: 0,
          status: const Value('full'),
        ),
      );
      await db.monthlyPaymentsDao.insertPayment(
        MonthlyPaymentsTableCompanion.insert(
          studentId: studentId,
          monthYear: currentMonth,
          baseAmount: 0,
          requiredAmount: 0,
          status: const Value('full'),
        ),
      );

      final row = (await db.studentsDao.getStudentById(studentId))!;
      await studentsRepo.updateStudent(
        StudentMapper.toEntity(row).copyWith(planId: planId),
      );

      final currentBill = (await db.monthlyPaymentsDao
          .getPaymentByStudentAndMonth(
            studentId: studentId,
            monthYear: currentMonth,
          ))!;
      expect(currentBill.requiredAmount, 200);
      expect(currentBill.status, 'unpaid');

      final pastBill = (await db.monthlyPaymentsDao.getPaymentByStudentAndMonth(
        studentId: studentId,
        monthYear: pastMonth,
      ))!;
      expect(pastBill.requiredAmount, 0);
      expect(pastBill.status, 'full');
    },
  );
}
