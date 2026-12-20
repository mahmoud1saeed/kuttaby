enum PaymentStatus {
  full('full', 'مدفوع'),
  partial('partial', 'جزئي'),
  unpaid('unpaid', 'غير مدفوع'),
  exempt('exempt', 'معفي');

  const PaymentStatus(this.value, this.labelAr);

  final String value;
  final String labelAr;

  static PaymentStatus fromValue(String raw) {
    return PaymentStatus.values.firstWhere(
      (e) => e.value == raw,
      orElse: () => PaymentStatus.unpaid,
    );
  }
}
