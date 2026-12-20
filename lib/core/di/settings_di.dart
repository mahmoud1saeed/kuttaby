import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/dashboard/presentation/cubit/dashboard_cubit.dart';
import '../../features/settings/data/datasources/settings_local_datasource.dart';
import '../../features/settings/data/repositories/settings_repository_impl.dart';
import '../../features/settings/domain/repositories/settings_repository.dart';
import '../../features/settings/domain/usecases/get_app_settings_usecase.dart';
import '../../features/settings/domain/usecases/update_absence_threshold_usecase.dart';
import '../../features/settings/domain/usecases/update_evaluation_levels_usecase.dart';
import '../../features/settings/domain/usecases/update_kuttab_name_usecase.dart';
import '../../features/settings/domain/usecases/update_theme_mode_usecase.dart';
import '../../features/settings/domain/usecases/update_whatsapp_templates_usecase.dart';
import '../../features/settings/presentation/cubit/settings_cubit.dart';

void registerSettingsAndDashboardDependencies(GetIt sl) {
  sl
    ..registerLazySingleton<SettingsLocalDataSource>(
      () => SettingsLocalDataSource(sl<SharedPreferences>()),
    )
    ..registerLazySingleton<SettingsRepository>(
      () => SettingsRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetAppSettingsUseCase(sl()))
    ..registerLazySingleton(() => UpdateKuttabNameUseCase(sl()))
    ..registerLazySingleton(() => UpdateWhatsappTemplatesUseCase(sl()))
    ..registerLazySingleton(() => UpdateEvaluationLevelsUseCase(sl()))
    ..registerLazySingleton(() => UpdateAbsenceThresholdUseCase(sl()))
    ..registerLazySingleton(() => UpdateThemeModeUseCase(sl()))
    ..registerFactory(
      () => SettingsCubit(
        getSettings: sl(),
        updateKuttabName: sl(),
        updateWhatsappTemplates: sl(),
        updateEvaluationLevels: sl(),
        updateAbsenceThreshold: sl(),
        updateThemeMode: sl(),
        themeController: sl(),
      ),
    )
    ..registerFactory(
      () => DashboardCubit(
        getSettings: sl(),
        getStudents: sl(),
        getFamilies: sl(),
        getSchedules: sl(),
        getLatestNotes: sl(),
        getMonthOverview: sl(),
        getAbsenceAlerts: sl(),
      ),
    );
}
