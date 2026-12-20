import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/database/app_database.dart';
import 'package:kuttaby/core/errors/failures.dart';
import 'package:kuttaby/features/payments/data/datasources/payments_local_datasource.dart';
import 'package:kuttaby/features/payments/data/repositories/payments_repository_impl.dart';
import 'package:kuttaby/features/payments/domain/entities/payment_status.dart';

void main() {
  late AppDatabase db;
  late PaymentsRepositoryImpl repo;
  late int scheduleId;
  late int planId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = PaymentsRepositoryImpl(
      PaymentsLocalDataSource(
        db.monthlyPaymentsDao,
        db.paymentTransactionsDao,
        db.studentsDao,
        db.paymentPlansDao,
        db.schedulesDao,
        db.familiesDao,
      ),
    );
    scheduleId = await db.schedulesDao.insertSchedule(
      SchedulesTableCompanion.insert(
        name: 'مسائي',
        category: 'girls',
        days: 'الأحد',
        startTime: '16:00',
        endTime: '18:00',
      ),
    );
    planId = await db.paymentPlansDao.insertPlan(
      PaymentPlansTableCompanion.insert(name: 'شهري', defaultAmount: 180),
    );
  });

  tearDown(() async => db.close());

  test(
    'single-month exempt does not alter student permanent feeType',
    () async {
      final studentId = await db.studentsDao.insertStudent(
        StudentsTableCompanion.insert(
          name: 'حفصة',
          scheduleId: Value(scheduleId),
          planId: Value(planId),
          createdAt: Value(DateTime(2026, 1, 1)),
        ),
      );

      await repo.generateMonthBilling('2026-11');
      await repo.generateMonthBilling('2026-12');
      final bills = (await repo.getStudentPayments(studentId)).dataOrNull!;
      final nov = bills.firstWhere((b) => b.monthYear == '2026-11');
      final dec = bills.firstWhere((b) => b.monthYear == '2026-12');

      final exemptRes = await repo.setMonthlyExemption(
        monthlyPaymentId: nov.id,
        exempt: true,
      );
      expect(exemptRes.dataOrNull!.status, PaymentStatus.exempt);
      expect(exemptRes.dataOrNull!.remainingAmount, 0);

      final studentRow = await db.studentsDao.getStudentById(studentId);
      expect(studentRow!.feeType, 'plan');
      expect(dec.status, PaymentStatus.unpaid);

      final revert = await repo.setMonthlyExemption(
        monthlyPaymentId: nov.id,
        exempt: false,
      );
      expect(revert.dataOrNull!.status, PaymentStatus.unpaid);
    },
  );

  test('rejects single-month exempt when month already has payments', () async {
    final studentId = await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'معاذ',
        scheduleId: Value(scheduleId),
        planId: Value(planId),
        createdAt: Value(DateTime(2026, 1, 1)),
      ),
    );
    await repo.generateMonthBilling('2026-12');
    final bill = (await repo.getStudentPayments(studentId)).dataOrNull!.single;
    await repo.recordPayment(monthlyPaymentId: bill.id, amount: 50);

    final res = await repo.setMonthlyExemption(
      monthlyPaymentId: bill.id,
      exempt: true,
    );
    expect(res.failureOrNull, isA<ValidationFailure>());
  });
}
