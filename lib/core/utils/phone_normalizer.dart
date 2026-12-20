abstract final class PhoneNormalizer {
  /// Returns digits-only international format suitable for `https://wa.me/<digits>`.
  static String? normalizeForWhatsApp(String? rawPhone) {
    if (rawPhone == null) return null;
    var digits = rawPhone.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return null;

    if (digits.startsWith('00')) {
      digits = digits.substring(2);
    }
    // Convert local Egyptian mobile format (01XXXXXXXXX) to 201XXXXXXXXX.
    if (digits.length == 11 && digits.startsWith('01')) {
      digits = '2$digits';
    }
    if (digits.length < 8) return null;
    return digits;
  }
}
