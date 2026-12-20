enum NoteCategory {
  educational('educational', 'تعليمية'),
  behavior('behavior', 'سلوكية'),
  admin('admin', 'إدارية'),
  parentContact('parent_contact', 'تواصل ولي أمر'),
  general('general', 'عامة');

  const NoteCategory(this.value, this.labelAr);

  final String value;
  final String labelAr;

  static NoteCategory fromValue(String raw) {
    return NoteCategory.values.firstWhere(
      (c) => c.value == raw,
      orElse: () => NoteCategory.general,
    );
  }
}
