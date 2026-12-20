import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:share_plus/share_plus.dart';

import '../errors/failures.dart';
import '../errors/result.dart';
import 'sqlite_snapshot_service.dart';

class LocalBackupService {
  const LocalBackupService(this._snapshotService);

  final SqliteSnapshotService _snapshotService;

  Future<Result<void>> exportAndShare() async {
    final snapshotResult = await _snapshotService.createSnapshot();
    if (snapshotResult is Err<File>) return Err(snapshotResult.failure);
    final file = (snapshotResult as Success<File>).data;
    try {
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          text: 'نسخة احتياطية من تطبيق كُتّابي',
          subject: 'نسخة احتياطية - كُتّابي',
        ),
      );
      return const Success(null);
    } catch (_) {
      return const Err(DatabaseFailure('تعذر مشاركة ملف النسخة الاحتياطية'));
    }
  }

  Future<Result<File?>> pickBackupFile() async {
    try {
      final picked = await FilePicker.pickFile(type: FileType.any);
      if (picked == null || picked.path == null) return const Success(null);
      return Success(File(picked.path!));
    } catch (_) {
      return const Err(DatabaseFailure('تعذر فتح منتقي الملفات'));
    }
  }

  Future<Result<bool>> importAndRestore() async {
    final pickedResult = await pickBackupFile();
    if (pickedResult is Err<File?>) return Err(pickedResult.failure);
    final file = (pickedResult as Success<File?>).data;
    if (file == null) return const Success(false);
    final restoreResult = await _snapshotService.restoreFromFile(file);
    return restoreResult.fold(
      onSuccess: (_) => const Success(true),
      onFailure: Err.new,
    );
  }
}
