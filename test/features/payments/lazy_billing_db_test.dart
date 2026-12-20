import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/database/app_database.dart';
import 'package:kuttaby/features/payments/data/datasources/payments_local_datasource.dart';
import 'package:kuttaby/features/payments/data/repositories/payments_repository_impl.dart';

void main() {
  late AppDatabase db;
  late PaymentsRepositoryImpl paymentsRepo;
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
      ),
    );
    await db.studentsDao.insertStudent(
      StudentsTableCompanion.insert(
        name: 'مؤرشف',
        scheduleId: Value(scheduleId),
        planId: Value(planId),
        isActive: const Value(false),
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
}
