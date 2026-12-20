abstract final class MonthYearHelper {
  static const List<String> _arabicMonths = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  static String fromDate(DateTime date) {
    final m = date.month.toString().padLeft(2, '0');
    return '${date.year}-$m';
  }

  static String current() => fromDate(DateTime.now());

  static String dateToIso(DateTime date) {
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '${date.year}-$m-$d';
  }

  static String shift(String monthYear, int deltaMonths) {
    final parsed = _parse(monthYear);
    final next = DateTime(parsed.year, parsed.month + deltaMonths);
    return fromDate(next);
  }

  static String labelAr(String monthYear) {
    final parsed = _parse(monthYear);
    return '${_arabicMonths[parsed.month - 1]} ${parsed.year}';
  }

  static bool isValid(String monthYear) {
    return RegExp(r'^\d{4}-(0[1-9]|1[0-2])$').hasMatch(monthYear);
  }

  static DateTime _parse(String monthYear) {
    final parts = monthYear.split('-');
    if (parts.length != 2) return DateTime.now();
    final year = int.tryParse(parts[0]) ?? DateTime.now().year;
    final month = int.tryParse(parts[1]) ?? DateTime.now().month;
    return DateTime(year, month.clamp(1, 12));
  }
}
