import 'package:get_it/get_it.dart';

import '../../features/achievements/domain/usecases/get_all_achievements_usecase.dart';
import '../../features/families/domain/usecases/watch_families_changes_usecase.dart';
import '../../features/payment_plans/domain/usecases/watch_payment_plans_changes_usecase.dart';
import '../../features/students/data/datasources/students_local_datasource.dart';
import '../../features/students/data/repositories/students_repository_impl.dart';
import '../../features/students/domain/repositories/students_repository.dart';
import '../../features/students/domain/usecases/archive_student_usecase.dart';
import '../../features/students/domain/usecases/create_student_usecase.dart';
import '../../features/students/domain/usecases/delete_student_usecase.dart';
import '../../features/students/domain/usecases/get_student_profile_usecase.dart';
import '../../features/students/domain/usecases/get_students_usecase.dart';
import '../../features/students/domain/usecases/restore_student_usecase.dart';
import '../../features/students/domain/usecases/transfer_student_schedule_usecase.dart';
import '../../features/students/domain/usecases/update_student_usecase.dart';
import '../../features/students/presentation/cubit/student_profile_cubit.dart';
import '../../features/students/presentation/cubit/students_cubit.dart';
import '../database/app_database.dart';

void registerStudentsDependencies(GetIt sl) {
  sl
    ..registerLazySingleton<StudentsLocalDataSource>(
      () => StudentsLocalDataSource(
        sl<AppDatabase>().studentsDao,
        sl<AppDatabase>().schedulesDao,
        sl<AppDatabase>().familiesDao,
        sl<AppDatabase>().monthlyPaymentsDao,
        sl<AppDatabase>().paymentPlansDao,
      ),
    )
    ..registerLazySingleton<StudentsRepository>(
      () => StudentsRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetStudentsUseCase(sl()))
    ..registerLazySingleton(() => GetStudentProfileUseCase(sl()))
    ..registerLazySingleton(() => CreateStudentUseCase(sl()))
    ..registerLazySingleton(() => UpdateStudentUseCase(sl()))
    ..registerLazySingleton(() => TransferStudentScheduleUseCase(sl()))
    ..registerLazySingleton(() => ArchiveStudentUseCase(sl()))
    ..registerLazySingleton(() => RestoreStudentUseCase(sl()))
    ..registerLazySingleton(() => DeleteStudentUseCase(sl()))
    ..registerFactory(
      () => StudentsCubit(
        getStudents: sl(),
        createStudent: sl(),
        getSchedules: sl(),
        getFamilies: sl(),
        getPlans: sl(),
        getAllAchievements: sl<GetAllAchievementsUseCase>(),
        watchFamiliesChanges: sl<WatchFamiliesChangesUseCase>(),
        watchPlansChanges: sl<WatchPaymentPlansChangesUseCase>(),
      ),
    )
    ..registerFactory(
      () => StudentProfileCubit(
        getProfile: sl(),
        updateStudent: sl(),
        transferSchedule: sl(),
        archiveStudent: sl(),
        restoreStudent: sl(),
        deleteStudent: sl(),
        getSchedules: sl(),
        getFamilies: sl(),
        getPlans: sl(),
      ),
    );
}
