enum AchievementType {
  khatmah('khatmah', 'ختمة', 'خاتم', 'خاتمون'),
  ijazah('ijazah', 'إجازة', 'مجاز', 'مجازون');

  const AchievementType(
    this.value,
    this.labelAr,
    this.badgeLabelAr,
    this.filterLabelAr,
  );

  final String value;
  final String labelAr;
  final String badgeLabelAr;
  final String filterLabelAr;

  static AchievementType fromValue(String value) {
    return switch (value) {
      'ijazah' => AchievementType.ijazah,
      _ => AchievementType.khatmah,
    };
  }
}
