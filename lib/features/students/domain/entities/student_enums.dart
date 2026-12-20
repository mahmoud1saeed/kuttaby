enum FeeType {
  plan('plan', 'باقة'),
  custom('custom', 'مبلغ مخصص'),
  exempt('exempt', 'معفي دائمًا');

  const FeeType(this.value, this.labelAr);

  final String value;
  final String labelAr;

  static FeeType fromValue(String raw) {
    return FeeType.values.firstWhere(
      (e) => e.value == raw,
      orElse: () => FeeType.plan,
    );
  }
}

enum DiscountType {
  fixed('fixed', 'مبلغ ثابت'),
  percent('percent', 'نسبة مئوية');

  const DiscountType(this.value, this.labelAr);

  final String value;
  final String labelAr;

  static DiscountType? fromValue(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    return DiscountType.values.firstWhere(
      (e) => e.value == raw,
      orElse: () => DiscountType.fixed,
    );
  }
}
