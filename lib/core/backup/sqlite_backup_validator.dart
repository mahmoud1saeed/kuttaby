import 'dart:io';

import 'package:sqlite3/sqlite3.dart';

import '../errors/failures.dart';
import '../errors/result.dart';

class SqliteBackupValidator {
  const SqliteBackupValidator();

  Result<int> validateFile(File file, {required int maxSchemaVersion}) {
    if (!file.existsSync() || file.lengthSync() == 0) {
      return const Err(
        ValidationFailure('ملف النسخة الاحتياطية غير صالح أو فارغ'),
      );
    }

    Database? db;
    try {
      db = sqlite3.open(file.path, mode: OpenMode.readOnly);
      final integrityRows = db.select('PRAGMA integrity_check;');
      final integrityOk =
          integrityRows.length == 1 &&
          integrityRows.first.values.first?.toString().toLowerCase() == 'ok';
      if (!integrityOk) {
        return const Err(
          ValidationFailure('ملف النسخة الاحتياطية تالف (فشل فحص السلامة)'),
        );
      }

      final versionRows = db.select('PRAGMA user_version;');
      final version = versionRows.isEmpty
          ? 0
          : (versionRows.first.values.first as int? ?? 0);
      if (version <= 0) {
        return const Err(
          ValidationFailure('ملف النسخة لا يطابق بنية تطبيق كُتّابي'),
        );
      }
      if (version > maxSchemaVersion) {
        return const Err(
          ValidationFailure(
            'النسخة الاحتياطية من إصدار أحدث من التطبيق، يرجى تحديث التطبيق أولاً',
          ),
        );
      }
      return Success(version);
    } on SqliteException {
      return const Err(
        ValidationFailure(
          'ملف النسخة الاحتياطية تالف أو ليس قاعدة بيانات SQLite',
        ),
      );
    } catch (_) {
      return const Err(ValidationFailure('تعذر فحص ملف النسخة الاحتياطية'));
    } finally {
      db?.close();
    }
  }
}
