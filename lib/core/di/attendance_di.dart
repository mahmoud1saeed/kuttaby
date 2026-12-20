import 'package:get_it/get_it.dart';

import '../../features/attendance/data/datasources/attendance_local_datasource.dart';
import '../../features/attendance/data/repositories/attendance_repository_impl.dart';
import '../../features/attendance/domain/repositories/attendance_repository.dart';
import '../../features/attendance/domain/usecases/get_absence_alerts_usecase.dart';
import '../../features/attendance/domain/usecases/get_schedule_sessions_usecase.dart';
import '../../features/attendance/domain/usecases/get_session_attendance_usecase.dart';
import '../../features/attendance/domain/usecases/get_student_monthly_attendance_usecase.dart';
import '../../features/attendance/domain/usecases/mark_session_canceled_usecase.dart';
import '../../features/attendance/domain/usecases/reopen_session_usecase.dart';
import '../../features/attendance/domain/usecases/save_session_attendance_usecase.dart';
import '../../features/attendance/presentation/cubit/attendance_cubit.dart';
import '../../features/attendance/presentation/cubit/past_sessions_cubit.dart';
import '../../features/attendance/presentation/cubit/student_attendance_cubit.dart';
import '../database/app_database.dart';

void registerAttendanceDependencies(GetIt sl) {
  final db = sl<AppDatabase>();
  sl
    ..registerLazySingleton<AttendanceLocalDataSource>(
      () => AttendanceLocalDataSource(
        database: db,
        sessionsDao: db.sessionsDao,
        recordsDao: db.attendanceRecordsDao,
        studentsDao: db.studentsDao,
        schedulesDao: db.schedulesDao,
        familiesDao: db.familiesDao,
      ),
    )
    ..registerLazySingleton<AttendanceRepository>(
      () => AttendanceRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetSessionAttendanceUseCase(sl()))
    ..registerLazySingleton(() => SaveSessionAttendanceUseCase(sl()))
    ..registerLazySingleton(() => MarkSessionCanceledUseCase(sl()))
    ..registerLazySingleton(() => ReopenSessionUseCase(sl()))
    ..registerLazySingleton(() => GetScheduleSessionsUseCase(sl()))
    ..registerLazySingleton(() => GetStudentMonthlyAttendanceUseCase(sl()))
    ..registerLazySingleton(() => GetAbsenceAlertsUseCase(sl()))
    ..registerFactory(
      () => AttendanceCubit(
        getSessionAttendance: sl(),
        saveSessionAttendance: sl(),
        markSessionCanceled: sl(),
        reopenSession: sl(),
      ),
    )
    ..registerFactory(() => PastSessionsCubit(sl()))
    ..registerFactory(() => StudentAttendanceCubit(sl()));
}
