import 'package:get_it/get_it.dart';

import '../../features/student_progress/data/datasources/student_progress_local_datasource.dart';
import '../../features/student_progress/data/repositories/student_progress_repository_impl.dart';
import '../../features/student_progress/domain/repositories/student_progress_repository.dart';
import '../../features/student_progress/domain/usecases/add_student_progress_usecase.dart';
import '../../features/student_progress/domain/usecases/get_student_progress_usecase.dart';
import '../../features/student_progress/presentation/cubit/student_progress_cubit.dart';
import '../database/app_database.dart';

void registerStudentProgressDependencies(GetIt sl) {
  sl
    ..registerLazySingleton<StudentProgressLocalDataSource>(
      () =>
          StudentProgressLocalDataSource(sl<AppDatabase>().studentProgressDao),
    )
    ..registerLazySingleton<StudentProgressRepository>(
      () => StudentProgressRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetStudentProgressUseCase(sl()))
    ..registerLazySingleton(() => AddStudentProgressUseCase(sl()))
    ..registerFactory(
      () => StudentProgressCubit(
        getProgress: sl(),
        addProgress: sl(),
        getSettings: sl(),
      ),
    );
}
