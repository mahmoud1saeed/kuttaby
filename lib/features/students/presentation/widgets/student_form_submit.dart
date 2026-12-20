import '../../domain/entities/student_enums.dart';

typedef StudentFormSubmit = Future<String?> Function({
  required String name,
  int? scheduleId,
  String? phone,
  int? familyId,
  int? planId,
  required FeeType feeType,
  double? customAmount,
  DiscountType? discountType,
  double? discountValue,
  String? notes,
  DateTime? createdAt,
});
