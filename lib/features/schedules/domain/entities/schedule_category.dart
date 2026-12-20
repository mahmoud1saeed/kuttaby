enum ScheduleCategory {
  boys('boys', 'صبيان'),
  girls('girls', 'بنات'),
  general('general', 'عام');

  const ScheduleCategory(this.value, this.labelAr);

  final String value;
  final String labelAr;

  static ScheduleCategory fromValue(String raw) {
    return ScheduleCategory.values.firstWhere(
      (c) => c.value == raw,
      orElse: () => ScheduleCategory.general,
    );
  }
}
