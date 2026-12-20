import 'package:get_it/get_it.dart';

import '../../features/expenses/data/datasources/expenses_local_datasource.dart';
import '../../features/expenses/data/repositories/expenses_repository_impl.dart';
import '../../features/expenses/domain/repositories/expenses_repository.dart';
import '../../features/expenses/domain/usecases/create_expense_usecase.dart';
import '../../features/expenses/domain/usecases/delete_expense_usecase.dart';
import '../../features/expenses/domain/usecases/get_expenses_by_month_usecase.dart';
import '../../features/expenses/domain/usecases/update_expense_usecase.dart';
import '../../features/expenses/presentation/cubit/expenses_cubit.dart';
import '../database/app_database.dart';

void registerExpensesDependencies(GetIt sl) {
  sl
    ..registerLazySingleton<ExpensesLocalDataSource>(
      () => ExpensesLocalDataSource(sl<AppDatabase>().expensesDao),
    )
    ..registerLazySingleton<ExpensesRepository>(
      () => ExpensesRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetExpensesByMonthUseCase(sl()))
    ..registerLazySingleton(() => CreateExpenseUseCase(sl()))
    ..registerLazySingleton(() => UpdateExpenseUseCase(sl()))
    ..registerLazySingleton(() => DeleteExpenseUseCase(sl()))
    ..registerFactory(
      () => ExpensesCubit(
        getExpenses: sl(),
        createExpense: sl(),
        updateExpense: sl(),
        deleteExpense: sl(),
      ),
    );
}
