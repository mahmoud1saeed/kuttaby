import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../database/app_database.dart';
import '../errors/failures.dart';
import '../errors/result.dart';
import 'backup_constants.dart';
import 'sqlite_backup_validator.dart';

class SqliteSnapshotService {
  const SqliteSnapshotService({
    required this.validator,
    required this.getDatabase,
    required this.getDatabasePath,
    required this.schemaVersion,
    required this.closeAndReopen,
    this.getTempDirectory,
  });

  final SqliteBackupValidator validator;
  final AppDatabase Function() getDatabase;
  final Future<String> Function() getDatabasePath;
  final int schemaVersion;
  final Future<void> Function(Future<void> Function() replaceAction)
  closeAndReopen;
  final Future<Directory> Function()? getTempDirectory;

  Future<Result<File>> createSnapshot({String? targetPath}) async {
    try {
      final resolvedPath = targetPath ?? await _defaultSnapshotPath();
      final outFile = File(resolvedPath);
      if (outFile.existsSync()) outFile.deleteSync();
      final escaped = outFile.path.replaceAll("'", "''");
      await getDatabase().customStatement("VACUUM INTO '$escaped'");
      final validation = validator.validateFile(
        outFile,
        maxSchemaVersion: schemaVersion,
      );
      if (validation is Err<int>) {
        if (outFile.existsSync()) outFile.deleteSync();
        return Err(validation.failure);
      }
      return Success(outFile);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر إنشاء النسخة الاحتياطية'));
    }
  }

  Future<Result<void>> restoreFromFile(File candidate) async {
    final validation = validator.validateFile(
      candidate,
      maxSchemaVersion: schemaVersion,
    );
    if (validation is Err<int>) return Err(validation.failure);

    try {
      final dbPath = await getDatabasePath();
      await closeAndReopen(() async {
        await replaceDatabaseFile(source: candidate, targetDbPath: dbPath);
      });
      return const Success(null);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر استعادة قاعدة البيانات'));
    }
  }

  Future<bool> isDatabaseEmpty() async {
    final db = getDatabase();
    final rows = await db
        .customSelect(
          'SELECT '
          '(SELECT COUNT(*) FROM schedules) + '
          '(SELECT COUNT(*) FROM students) + '
          '(SELECT COUNT(*) FROM families) AS total',
        )
        .get();
    final total = rows.isEmpty ? 0 : (rows.first.data['total'] as int? ?? 0);
    return total == 0;
  }

  static Future<void> replaceDatabaseFile({
    required File source,
    required String targetDbPath,
  }) async {
    final target = File(targetDbPath);
    final staged = File('$targetDbPath.restore_tmp');
    if (staged.existsSync()) await staged.delete();
    await source.copy(staged.path);

    for (final suffix in const ['-wal', '-shm']) {
      final sidecar = File('$targetDbPath$suffix');
      if (sidecar.existsSync()) await sidecar.delete();
    }

    if (target.existsSync()) await target.delete();
    await staged.rename(targetDbPath);
  }

  Future<String> _defaultSnapshotPath() async {
    final dir = await (getTempDirectory ?? getTemporaryDirectory)();
    final name = BackupConstants.formatFileName(DateTime.now());
    return p.join(dir.path, name);
  }
}
