import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/settings/data/datasources/settings_local_datasource.dart';
import '../backup/auto_backup_service.dart';
import '../backup/cloud_backup_datasource.dart';
import '../backup/database_dirty_tracker.dart';
import '../database/app_database.dart';
import '../database/app_session_controller.dart';
import '../theme/app_theme_controller.dart';
import '../update/github_update_service.dart';
import 'achievements_di.dart';
import 'attendance_di.dart';
import 'backup_di.dart';
import 'expenses_di.dart';
import 'families_di.dart';
import 'payment_plans_di.dart';
import 'payments_di.dart';
import 'schedules_di.dart';
import 'settings_di.dart';
import 'student_notes_di.dart';
import 'student_progress_di.dart';
import 'students_di.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  final prefs = await SharedPreferences.getInstance();
  final session = AppSessionController();
  final themeController = AppThemeController(
    AppThemeController.fromStorage(
      prefs.getString(SettingsLocalDataSource.themeModeKey),
    ),
  );
  _registerGraph(
    prefs: prefs,
    session: session,
    themeController: themeController,
  );
  sl<DatabaseDirtyTracker>().attach(sl<AppDatabase>());
}

void _registerGraph({
  required SharedPreferences prefs,
  required AppSessionController session,
  required AppThemeController themeController,
  CloudBackupDatasource? existingCloud,
}) {
  sl
    ..registerLazySingleton<SharedPreferences>(() => prefs)
    ..registerLazySingleton<AppSessionController>(() => session)
    ..registerLazySingleton<AppThemeController>(() => themeController)
    ..registerLazySingleton<AppDatabase>(AppDatabase.new)
    ..registerLazySingleton<GithubUpdateService>(GithubUpdateService.new);

  registerSchedulesDependencies(sl);
  registerPaymentPlansDependencies(sl);
  registerFamiliesDependencies(sl);
  registerStudentsDependencies(sl);
  registerStudentNotesDependencies(sl);
  registerStudentProgressDependencies(sl);
  registerAchievementsDependencies(sl);
  registerAttendanceDependencies(sl);
  registerExpensesDependencies(sl);
  registerPaymentsAndFinanceDependencies(sl);
  registerSettingsAndDashboardDependencies(sl);
  registerBackupDependencies(
    sl,
    onCloseAndReopenDatabase: _closeAndReopenDatabase,
    existingCloudDatasource: existingCloud,
  );
}

Future<void> _closeAndReopenDatabase(
  Future<void> Function() replaceAction,
) async {
  final prefs = sl<SharedPreferences>();
  final session = sl<AppSessionController>();
  final themeController = sl<AppThemeController>();
  final cloud = sl<CloudBackupDatasource>();
  final tracker = sl<DatabaseDirtyTracker>();
  final autoBackup = sl<AutoBackupService>();
  final oldDb = sl<AppDatabase>();

  tracker.pause();
  await tracker.dispose();
  await autoBackup.dispose();
  await oldDb.close();

  await replaceAction();

  await sl.reset(dispose: false);
  _registerGraph(
    prefs: prefs,
    session: session,
    themeController: themeController,
    existingCloud: cloud,
  );
  sl<DatabaseDirtyTracker>().attach(sl<AppDatabase>());
  await sl<AutoBackupService>().start();
  session.notifyDatabaseRestored();
}
