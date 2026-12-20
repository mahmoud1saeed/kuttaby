import 'package:get_it/get_it.dart';

import '../../features/schedules/data/datasources/schedules_local_datasource.dart';
import '../../features/schedules/data/repositories/schedules_repository_impl.dart';
import '../../features/schedules/domain/repositories/schedules_repository.dart';
import '../../features/schedules/domain/usecases/create_schedule_usecase.dart';
import '../../features/schedules/domain/usecases/delete_schedule_usecase.dart';
import '../../features/schedules/domain/usecases/get_schedules_usecase.dart';
import '../../features/schedules/domain/usecases/toggle_schedule_active_usecase.dart';
import '../../features/schedules/domain/usecases/update_schedule_usecase.dart';
import '../../features/schedules/presentation/cubit/schedules_cubit.dart';
import '../database/app_database.dart';

void registerSchedulesDependencies(GetIt sl) {
  sl
    ..registerLazySingleton<SchedulesLocalDataSource>(
      () => SchedulesLocalDataSource(sl<AppDatabase>().schedulesDao),
    )
    ..registerLazySingleton<SchedulesRepository>(
      () => SchedulesRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetSchedulesUseCase(sl()))
    ..registerLazySingleton(() => CreateScheduleUseCase(sl()))
    ..registerLazySingleton(() => UpdateScheduleUseCase(sl()))
    ..registerLazySingleton(() => ToggleScheduleActiveUseCase(sl()))
    ..registerLazySingleton(() => DeleteScheduleUseCase(sl()))
    ..registerFactory(
      () => SchedulesCubit(
        getSchedules: sl(),
        createSchedule: sl(),
        updateSchedule: sl(),
        toggleScheduleActive: sl(),
        deleteSchedule: sl(),
      ),
    );
}
