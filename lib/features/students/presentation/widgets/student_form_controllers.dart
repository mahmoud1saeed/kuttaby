import 'package:flutter/material.dart';

import '../../domain/entities/student.dart';
import '../../domain/entities/student_enums.dart';
import 'student_form_submit.dart';

class StudentFormControllers {
  StudentFormControllers(Student? student)
    : name = TextEditingController(text: student?.name ?? ''),
      phone = TextEditingController(text: student?.phone ?? ''),
      customAmount = TextEditingController(
        text: student?.customAmount?.toString() ?? '',
      ),
      discountValue = TextEditingController(
        text: student?.discountValue?.toString() ?? '',
      ),
      notes = TextEditingController(text: student?.notes ?? '');

  final TextEditingController name;
  final TextEditingController phone;
  final TextEditingController customAmount;
  final TextEditingController discountValue;
  final TextEditingController notes;

  Future<String?> submitTo({
    required StudentFormSubmit onSubmit,
    required int? scheduleId,
    required int? familyId,
    required int? planId,
    required FeeType feeType,
    required DiscountType? discountType,
  }) => onSubmit(
    name: name.text,
    scheduleId: scheduleId,
    phone: phone.text,
    familyId: familyId,
    planId: feeType == FeeType.plan ? planId : null,
    feeType: feeType,
    customAmount: double.tryParse(customAmount.text.trim()),
    discountType: feeType == FeeType.exempt ? null : discountType,
    discountValue: discountType == null
        ? null
        : double.tryParse(discountValue.text.trim()),
    notes: notes.text,
  );

  void dispose() {
    name.dispose();
    phone.dispose();
    customAmount.dispose();
    discountValue.dispose();
    notes.dispose();
  }
}
