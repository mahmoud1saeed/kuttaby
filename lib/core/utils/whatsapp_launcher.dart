import 'package:url_launcher/url_launcher.dart';

import 'phone_normalizer.dart';

class WhatsAppLaunchResult {
  const WhatsAppLaunchResult({required this.launched, this.errorMessage});

  final bool launched;
  final String? errorMessage;
}

abstract final class WhatsAppLauncher {
  static Uri? buildUri({required String? phone, required String message}) {
    final normalized = PhoneNormalizer.normalizeForWhatsApp(phone);
    if (normalized == null) return null;
    return Uri.https('wa.me', '/$normalized', {'text': message});
  }

  static Future<WhatsAppLaunchResult> openChat({
    required String? phone,
    required String message,
  }) async {
    final uri = buildUri(phone: phone, message: message);
    if (uri == null) {
      return const WhatsAppLaunchResult(
        launched: false,
        errorMessage: 'رقم الهاتف غير صالح أو غير مسجل',
      );
    }
    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok) {
        return const WhatsAppLaunchResult(
          launched: false,
          errorMessage: 'تعذر فتح تطبيق واتساب',
        );
      }
      return const WhatsAppLaunchResult(launched: true);
    } catch (_) {
      return const WhatsAppLaunchResult(
        launched: false,
        errorMessage: 'تعذر فتح تطبيق واتساب على هذا الجهاز',
      );
    }
  }
}
