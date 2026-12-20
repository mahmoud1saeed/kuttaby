import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuttaby/core/database/app_database.dart';
import 'package:kuttaby/features/expenses/data/datasources/expenses_local_datasource.dart';
import 'package:kuttaby/features/expenses/data/repositories/expenses_repository_impl.dart';
import 'package:kuttaby/features/expenses/domain/entities/expense_category.dart';
import 'package:kuttaby/features/payments/data/datasources/payments_local_datasource.dart';
import 'package:kuttaby/features/payments/data/repositories/payments_repository_impl.dart';
import 'package:kuttaby/features/payments/domain/entities/billing_calculator.dart';
import 'package:kuttaby/features/payments/domain/entities/payment_status.dart';
import 'package:kuttaby/features/payments/domain/usecases/commit_family_bulk_payment_usecase.dart';
import 'package:kuttaby/features/payments/domain/usecases/get_month_finance_overview_usecase.dart';
import 'package:kuttaby/features/payments/domain/usecases/undo_bulk_payment_usecase.dart';

void main() {
  late AppDatabase db;
  late PaymentsRepositoryImpl paymentsRepo;
  late ExpensesRepositoryImpl expensesRepo;
  late int scheduleId;
  late int planId;
  late int familyId;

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
    expensesRepo = ExpensesRepositoryImpl(
      ExpensesLocalDataSource(db.expensesDao),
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
    familyId = await db.familiesDao.insertFamily(
      FamiliesTableCompanion.insert(parentName: 'أبو عمر', parentPhone: '0100'),
    );
  });

  tearDown(() async => db.close());

  test(
    'bulk payment, undo by batchId, permanent exempt, and net income',
    () async {
      final s1 = await db.studentsDao.insertStudent(
        StudentsTableCompanion.insert(
          name: 'يوسف',
          scheduleId: Value(scheduleId),
          planId: Value(planId),
          familyId: Value(familyId),
        ),
      );
      await db.studentsDao.insertStudent(
        StudentsTableCompanion.insert(
          name: 'سلمى',
          scheduleId: Value(scheduleId),
          planId: Value(planId),
          familyId: Value(familyId),
          discountType: const Value('percent'),
          discountValue: const Value(25),
        ),
      );
      final sEx = await db.studentsDao.insertStudent(
        StudentsTableCompanion.insert(
          name: 'معفي',
          scheduleId: Value(scheduleId),
          feeType: const Value('exempt'),
        ),
      );

      await paymentsRepo.generateMonthBilling('2026-12');
      final fBills = (await paymentsRepo.getFamilyMonthPayments(
        familyId: familyId,
        monthYear: '2026-12',
      )).dataOrNull!;
      final allocs = BillingCalculator.distributeBulkAmount(
        bills: fBills,
        lumpSum: 250,
      );
      final batchId = (await CommitFamilyBulkPaymentUseCase(paymentsRepo)(
        allocations: allocs,
      )).dataOrNull!;

      final after = (await paymentsRepo.getFamilyMonthPayments(
        familyId: familyId,
        monthYear: '2026-12',
      )).dataOrNull!;
      expect(after.fold<double>(0, (a, b) => a + b.payment.paidAmount), 250);
      expect(
        after
            .firstWhere((b) => b.payment.studentId != s1)
            .payment
            .requiredAmount,
        150,
      );

      await expensesRepo.createExpense(
        title: 'كهرباء',
        amount: 100,
        category: ExpenseCategory.electricity,
        date: '2026-12-05',
      );
      final ov = (await GetMonthFinanceOverviewUseCase(
        paymentsRepo,
        expensesRepo,
      )('2026-12')).dataOrNull!;
      expect(ov.netIncome, 150);

      expect(
        (await UndoBulkPaymentUseCase(paymentsRepo)(batchId)).dataOrNull,
        2,
      );
      final undone = (await paymentsRepo.getFamilyMonthPayments(
        familyId: familyId,
        monthYear: '2026-12',
      )).dataOrNull!;
      expect(undone.every((b) => b.payment.paidAmount == 0), isTrue);
      expect(
        (await paymentsRepo.getStudentPayments(sEx)).dataOrNull!.single.status,
        PaymentStatus.exempt,
      );
    },
  );
}
