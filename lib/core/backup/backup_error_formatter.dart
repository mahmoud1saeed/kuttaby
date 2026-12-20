import 'package:google_sign_in/google_sign_in.dart';

abstract final class BackupErrorFormatter {
  static String format(String prefix, Object error) {
    if (error is GoogleSignInException) {
      final desc = error.description?.trim();
      final detail = (desc == null || desc.isEmpty)
          ? error.code.name
          : '${error.code.name}: $desc';
      return '$prefix ($detail)';
    }
    if (error is UnsupportedError) return error.message ?? 'غير مدعوم';
    if (error is StateError) return error.message;
    return '$prefix ($error)';
  }
}
