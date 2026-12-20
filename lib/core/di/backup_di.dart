import 'package:get_it/get_it.dart';

import '../../features/settings/data/datasources/settings_local_datasource.dart';
import '../../features/settings/presentation/cubit/backup_cubit.dart';
import '../backup/auto_backup_service.dart';
import '../backup/backup_preferences.dart';
import '../backup/cloud_backup_datasource.dart';
import '../backup/database_dirty_tracker.dart';
import '../backup/drive_backup_manager.dart';
import '../backup/google_drive_backup_datasource.dart';
import '../backup/local_backup_service.dart';
import '../backup/sqlite_backup_validator.dart';
import '../backup/sqlite_snapshot_service.dart';
import '../database/app_database.dart';
import '../database/database_connection.dart';

void registerBackupDependencies(
  GetIt sl, {
  required Future<void> Function(Future<void> Function() replaceAction)
  onCloseAndReopenDatabase,
  CloudBackupDatasource? existingCloudDatasource,
}) {
  final cloud = existingCloudDatasource ?? GoogleDriveBackupDatasource();
  final validator = const SqliteBackupValidator();

  sl
    ..registerLazySingleton<BackupPreferences>(
      () => sl<SettingsLocalDataSource>(),
    )
    ..registerLazySingleton<CloudBackupDatasource>(() => cloud)
    ..registerLazySingleton<SqliteBackupValidator>(() => validator)
    ..registerLazySingleton<SqliteSnapshotService>(
      () => SqliteSnapshotService(
        validator: sl(),
        getDatabase: () => sl<AppDatabase>(),
        getDatabasePath: getKuttabDatabasePath,
        schemaVersion: sl<AppDatabase>().schemaVersion,
        closeAndReopen: onCloseAndReopenDatabase,
      ),
    )
    ..registerLazySingleton<LocalBackupService>(() => LocalBackupService(sl()))
    ..registerLazySingleton<DriveBackupManager>(
      () => DriveBackupManager(
        cloudDatasource: sl(),
        snapshotService: sl(),
        preferences: sl(),
      ),
    )
    ..registerLazySingleton<DatabaseDirtyTracker>(
      () => DatabaseDirtyTracker(sl()),
    )
    ..registerLazySingleton<AutoBackupService>(
      () => AutoBackupService(
        manager: sl(),
        cloudDatasource: sl(),
        preferences: sl(),
      ),
    )
    ..registerFactory(
      () => BackupCubit(
        driveManager: sl(),
        localBackup: sl(),
        preferences: sl(),
        cloudDatasource: sl(),
      ),
    );
}
