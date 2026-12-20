enum SessionStatus {
  held('held', 'منعقدة'),
  canceled('canceled', 'ملغاة');

  const SessionStatus(this.dbValue, this.labelAr);

  final String dbValue;
  final String labelAr;

  static SessionStatus fromDb(String value) {
    return SessionStatus.values.firstWhere(
      (s) => s.dbValue == value,
      orElse: () => SessionStatus.held,
    );
  }
}

enum AttendanceStatus {
  present('present', 'حاضر'),
  absent('absent', 'غائب'),
  excused('excused', 'بعذر');

  const AttendanceStatus(this.dbValue, this.labelAr);

  final String dbValue;
  final String labelAr;

  static AttendanceStatus fromDb(String value) {
    return AttendanceStatus.values.firstWhere(
      (s) => s.dbValue == value,
      orElse: () => AttendanceStatus.present,
    );
  }
}
