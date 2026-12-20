enum ExpenseCategory {
  rent('rent', 'إيجار'),
  electricity('electricity', 'كهرباء ومرافق'),
  prizes('prizes', 'جوائز وتحفيز'),
  mushafs('mushafs', 'مصاحف وكتب'),
  supplies('supplies', 'مستلزمات'),
  other('other', 'أخرى');

  const ExpenseCategory(this.value, this.labelAr);

  final String value;
  final String labelAr;

  static ExpenseCategory fromValue(String raw) {
    return ExpenseCategory.values.firstWhere(
      (e) => e.value == raw,
      orElse: () => ExpenseCategory.other,
    );
  }
}
