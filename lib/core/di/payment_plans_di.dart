import 'package:get_it/get_it.dart';

import '../../features/payment_plans/data/datasources/payment_plans_local_datasource.dart';
import '../../features/payment_plans/data/repositories/payment_plans_repository_impl.dart';
import '../../features/payment_plans/domain/repositories/payment_plans_repository.dart';
import '../../features/payment_plans/domain/usecases/create_payment_plan_usecase.dart';
import '../../features/payment_plans/domain/usecases/delete_payment_plan_usecase.dart';
import '../../features/payment_plans/domain/usecases/get_payment_plans_usecase.dart';
import '../../features/payment_plans/domain/usecases/toggle_payment_plan_active_usecase.dart';
import '../../features/payment_plans/domain/usecases/update_payment_plan_usecase.dart';
import '../../features/payment_plans/domain/usecases/watch_payment_plans_changes_usecase.dart';
import '../../features/payment_plans/presentation/cubit/payment_plans_cubit.dart';
import '../database/app_database.dart';

void registerPaymentPlansDependencies(GetIt sl) {
  sl
    ..registerLazySingleton<PaymentPlansLocalDataSource>(
      () => PaymentPlansLocalDataSource(sl<AppDatabase>().paymentPlansDao),
    )
    ..registerLazySingleton<PaymentPlansRepository>(
      () => PaymentPlansRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetPaymentPlansUseCase(sl()))
    ..registerLazySingleton(() => CreatePaymentPlanUseCase(sl()))
    ..registerLazySingleton(() => UpdatePaymentPlanUseCase(sl()))
    ..registerLazySingleton(() => TogglePaymentPlanActiveUseCase(sl()))
    ..registerLazySingleton(() => DeletePaymentPlanUseCase(sl()))
    ..registerLazySingleton(() => WatchPaymentPlansChangesUseCase(sl()))
    ..registerFactory(
      () => PaymentPlansCubit(
        getPlans: sl(),
        createPlan: sl(),
        updatePlan: sl(),
        togglePlanActive: sl(),
        deletePlan: sl(),
        watchChanges: sl(),
      ),
    );
}
