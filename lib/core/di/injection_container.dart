import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../database/app_database.dart';
import 'families_di.dart';
import 'schedules_di.dart';
import 'settings_di.dart';
import 'student_notes_di.dart';
import 'students_di.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  final prefs = await SharedPreferences.getInstance();
  sl
    ..registerLazySingleton<SharedPreferences>(() => prefs)
    ..registerLazySingleton<AppDatabase>(AppDatabase.new);

  registerSchedulesDependencies(sl);
  registerFamiliesDependencies(sl);
  registerStudentsDependencies(sl);
  registerStudentNotesDependencies(sl);
  registerSettingsAndDashboardDependencies(sl);
}
