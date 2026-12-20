import 'package:get_it/get_it.dart';

import '../../features/student_notes/data/datasources/student_notes_local_datasource.dart';
import '../../features/student_notes/data/repositories/student_notes_repository_impl.dart';
import '../../features/student_notes/domain/repositories/student_notes_repository.dart';
import '../../features/student_notes/domain/usecases/create_student_note_usecase.dart';
import '../../features/student_notes/domain/usecases/delete_student_note_usecase.dart';
import '../../features/student_notes/domain/usecases/get_latest_notes_usecase.dart';
import '../../features/student_notes/domain/usecases/get_student_notes_usecase.dart';
import '../../features/student_notes/domain/usecases/update_student_note_usecase.dart';
import '../../features/student_notes/presentation/cubit/student_notes_cubit.dart';
import '../database/app_database.dart';

void registerStudentNotesDependencies(GetIt sl) {
  sl
    ..registerLazySingleton<StudentNotesLocalDataSource>(
      () => StudentNotesLocalDataSource(sl<AppDatabase>().studentNotesDao),
    )
    ..registerLazySingleton<StudentNotesRepository>(
      () => StudentNotesRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetStudentNotesUseCase(sl()))
    ..registerLazySingleton(() => GetLatestNotesUseCase(sl()))
    ..registerLazySingleton(() => CreateStudentNoteUseCase(sl()))
    ..registerLazySingleton(() => UpdateStudentNoteUseCase(sl()))
    ..registerLazySingleton(() => DeleteStudentNoteUseCase(sl()))
    ..registerFactory(
      () => StudentNotesCubit(
        getStudentNotes: sl(),
        createStudentNote: sl(),
        updateStudentNote: sl(),
        deleteStudentNote: sl(),
      ),
    );
}
