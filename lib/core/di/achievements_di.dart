import 'package:get_it/get_it.dart';

import '../../features/achievements/data/datasources/achievements_local_datasource.dart';
import '../../features/achievements/data/repositories/achievements_repository_impl.dart';
import '../../features/achievements/domain/repositories/achievements_repository.dart';
import '../../features/achievements/domain/usecases/add_achievement_usecase.dart';
import '../../features/achievements/domain/usecases/delete_achievement_usecase.dart';
import '../../features/achievements/domain/usecases/get_all_achievements_usecase.dart';
import '../../features/achievements/domain/usecases/get_distinguished_students_usecase.dart';
import '../../features/achievements/domain/usecases/get_student_achievements_usecase.dart';
import '../../features/achievements/domain/usecases/update_achievement_usecase.dart';
import '../../features/achievements/presentation/cubit/distinguished_students_cubit.dart';
import '../../features/achievements/presentation/cubit/student_achievements_cubit.dart';
import '../database/app_database.dart';

void registerAchievementsDependencies(GetIt sl) {
  sl
    ..registerLazySingleton<AchievementsLocalDataSource>(
      () => AchievementsLocalDataSource(
        sl<AppDatabase>().studentAchievementsDao,
        sl<AppDatabase>().studentsDao,
        sl<AppDatabase>().schedulesDao,
      ),
    )
    ..registerLazySingleton<AchievementsRepository>(
      () => AchievementsRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetStudentAchievementsUseCase(sl()))
    ..registerLazySingleton(() => GetAllAchievementsUseCase(sl()))
    ..registerLazySingleton(() => GetDistinguishedStudentsUseCase(sl()))
    ..registerLazySingleton(() => AddAchievementUseCase(sl()))
    ..registerLazySingleton(() => UpdateAchievementUseCase(sl()))
    ..registerLazySingleton(() => DeleteAchievementUseCase(sl()))
    ..registerFactory(
      () => StudentAchievementsCubit(
        getStudentAchievements: sl(),
        addAchievement: sl(),
        updateAchievement: sl(),
        deleteAchievement: sl(),
      ),
    )
    ..registerFactory(
      () => DistinguishedStudentsCubit(
        getDistinguishedStudents: sl(),
        getAllAchievements: sl(),
      ),
    );
}
