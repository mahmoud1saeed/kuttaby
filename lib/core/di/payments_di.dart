import 'package:drift/drift.dart' show TableUpdateQuery;
import 'package:get_it/get_it.dart';

import '../../features/finance/presentation/cubit/finance_cubit.dart';
import '../../features/students/domain/usecases/get_students_usecase.dart';
import '../../features/payments/data/datasources/payments_local_datasource.dart';
import '../../features/payments/data/repositories/payments_repository_impl.dart';
import '../../features/payments/domain/repositories/payments_repository.dart';
import '../../features/payments/domain/usecases/commit_family_bulk_payment_usecase.dart';
import '../../features/payments/domain/usecases/delete_transaction_usecase.dart';
import '../../features/payments/domain/usecases/generate_month_billing_usecase.dart';
import '../../features/payments/domain/usecases/generate_student_month_bill_usecase.dart';
import '../../features/payments/domain/usecases/get_family_batches_for_month_usecase.dart';
import '../../features/payments/domain/usecases/get_family_month_payments_usecase.dart';
import '../../features/payments/domain/usecases/get_month_finance_overview_usecase.dart';
import '../../features/payments/domain/usecases/get_month_payments_usecase.dart';
import '../../features/payments/domain/usecases/get_student_payments_usecase.dart';
import '../../features/payments/domain/usecases/get_transactions_for_payment_usecase.dart';
import '../../features/payments/domain/usecases/record_payment_usecase.dart';
import '../../features/payments/domain/usecases/set_monthly_exemption_usecase.dart';
import '../../features/payments/domain/usecases/undo_bulk_payment_usecase.dart';
import '../../features/payments/presentation/cubit/family_payments_cubit.dart';
import '../../features/payments/presentation/cubit/student_payments_cubit.dart';
import '../database/app_database.dart';

void registerPaymentsAndFinanceDependencies(GetIt sl) {
  sl
    ..registerLazySingleton<PaymentsLocalDataSource>(
      () => PaymentsLocalDataSource(
        sl<AppDatabase>().monthlyPaymentsDao,
        sl<AppDatabase>().paymentTransactionsDao,
        sl<AppDatabase>().studentsDao,
        sl<AppDatabase>().paymentPlansDao,
        sl<AppDatabase>().schedulesDao,
        sl<AppDatabase>().familiesDao,
      ),
    )
    ..registerLazySingleton<PaymentsRepository>(
      () => PaymentsRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GenerateMonthBillingUseCase(sl()))
    ..registerLazySingleton(() => GenerateStudentMonthBillUseCase(sl()))
    ..registerLazySingleton(() => GetMonthPaymentsUseCase(sl()))
    ..registerLazySingleton(() => GetStudentPaymentsUseCase(sl()))
    ..registerLazySingleton(() => GetFamilyMonthPaymentsUseCase(sl()))
    ..registerLazySingleton(() => GetFamilyBatchesForMonthUseCase(sl()))
    ..registerLazySingleton(() => GetTransactionsForPaymentUseCase(sl()))
    ..registerLazySingleton(() => RecordPaymentUseCase(sl()))
    ..registerLazySingleton(() => DeleteTransactionUseCase(sl()))
    ..registerLazySingleton(() => SetMonthlyExemptionUseCase(sl()))
    ..registerLazySingleton(() => CommitFamilyBulkPaymentUseCase(sl()))
    ..registerLazySingleton(() => UndoBulkPaymentUseCase(sl()))
    ..registerLazySingleton(() => GetMonthFinanceOverviewUseCase(sl(), sl()))
    ..registerFactory(
      () => StudentPaymentsCubit(
        generateMonthBilling: sl(),
        generateStudentMonthBill: sl(),
        getStudentPayments: sl(),
        recordPayment: sl(),
        setMonthlyExemption: sl(),
      ),
    )
    ..registerFactory(
      () => FamilyPaymentsCubit(
        getFamilyBills: sl(),
        getFamilyBatches: sl(),
        commitBulkPayment: sl(),
        undoBulkPayment: sl(),
      ),
    )
    ..registerFactory(() {
      final db = sl<AppDatabase>();
      return FinanceCubit(
        getMonthOverview: sl(),
        getMonthPayments: sl(),
        recordPayment: sl(),
        deleteTransaction: sl(),
        setMonthlyExemption: sl(),
        undoBulkPayment: sl(),
        getStudents: sl<GetStudentsUseCase>(),
        changesStream: db
            .tableUpdates(
              TableUpdateQuery.onAllTables([
                db.studentsTable,
                db.familiesTable,
                db.paymentPlansTable,
                db.monthlyPaymentsTable,
                db.paymentTransactionsTable,
                db.expensesTable,
              ]),
            )
            .map((_) {}),
      );
    });
}
