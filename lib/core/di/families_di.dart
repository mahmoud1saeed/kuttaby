import 'package:get_it/get_it.dart';

import '../../features/families/data/datasources/families_local_datasource.dart';
import '../../features/families/data/repositories/families_repository_impl.dart';
import '../../features/families/domain/repositories/families_repository.dart';
import '../../features/families/domain/usecases/assign_student_to_family_usecase.dart';
import '../../features/families/domain/usecases/create_family_usecase.dart';
import '../../features/families/domain/usecases/delete_family_usecase.dart';
import '../../features/families/domain/usecases/get_families_usecase.dart';
import '../../features/families/domain/usecases/get_family_by_id_usecase.dart';
import '../../features/families/domain/usecases/merge_families_usecase.dart';
import '../../features/families/domain/usecases/update_family_usecase.dart';
import '../../features/families/domain/usecases/watch_families_changes_usecase.dart';
import '../../features/families/presentation/cubit/families_cubit.dart';
import '../../features/families/presentation/cubit/family_add_student_cubit.dart';
import '../database/app_database.dart';

void registerFamiliesDependencies(GetIt sl) {
  sl
    ..registerLazySingleton<FamiliesLocalDataSource>(
      () => FamiliesLocalDataSource(
        sl<AppDatabase>().familiesDao,
        sl<AppDatabase>().studentsDao,
        sl<AppDatabase>().monthlyPaymentsDao,
        sl<AppDatabase>().paymentPlansDao,
      ),
    )
    ..registerLazySingleton<FamiliesRepository>(
      () => FamiliesRepositoryImpl(sl(), sl()),
    )
    ..registerLazySingleton(() => GetFamiliesUseCase(sl()))
    ..registerLazySingleton(() => GetFamilyByIdUseCase(sl()))
    ..registerLazySingleton(() => CreateFamilyUseCase(sl()))
    ..registerLazySingleton(() => UpdateFamilyUseCase(sl()))
    ..registerLazySingleton(() => AssignStudentToFamilyUseCase(sl()))
    ..registerLazySingleton(() => DeleteFamilyUseCase(sl()))
    ..registerLazySingleton(() => MergeFamiliesUseCase(sl()))
    ..registerLazySingleton(() => WatchFamiliesChangesUseCase(sl()))
    ..registerFactory(
      () => FamiliesCubit(
        getFamilies: sl(),
        getFamilyById: sl(),
        createFamily: sl(),
        updateFamily: sl(),
        assignStudent: sl(),
        mergeFamilies: sl(),
        deleteFamily: sl(),
        watchChanges: sl(),
      ),
    )
    ..registerFactory(
      () => FamilyAddStudentCubit(
        getStudents: sl(),
        getSchedules: sl(),
        getFamilies: sl(),
        getPlans: sl(),
        assignStudent: sl(),
        createStudent: sl(),
      ),
    );
}
