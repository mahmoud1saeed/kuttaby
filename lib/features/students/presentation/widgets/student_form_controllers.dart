import 'package:flutter/material.dart';

import '../../../../core/utils/month_year_helper.dart';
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
      notes = TextEditingController(text: student?.notes ?? ''),
      joinDate = _initialJoinDate(student) {
    joinDateText = TextEditingController(
      text: MonthYearHelper.dateToIso(joinDate),
    );
  }

  static DateTime _initialJoinDate(Student? student) {
    if (student != null) return student.createdAt;
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  final TextEditingController name;
  final TextEditingController phone;
  final TextEditingController customAmount;
  final TextEditingController discountValue;
  final TextEditingController notes;
  late final TextEditingController joinDateText;
  DateTime joinDate;

  Future<void> pickJoinDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initial = DateTime(joinDate.year, joinDate.month, joinDate.day);
    final first = DateTime(2015);
    final last = initial.isAfter(today) ? initial : today;
    final safeInitial = initial.isBefore(first) ? first : initial;
    final picked = await showDatePicker(
      context: context,
      helpText: 'تاريخ الانضمام',
      initialDate: safeInitial,
      firstDate: first,
      lastDate: last,
    );
    if (picked == null) return;
    joinDate = DateTime(picked.year, picked.month, picked.day);
    joinDateText.text = MonthYearHelper.dateToIso(joinDate);
  }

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
    createdAt: joinDate,
  );

  void dispose() {
    name.dispose();
    phone.dispose();
    customAmount.dispose();
    discountValue.dispose();
    notes.dispose();
    joinDateText.dispose();
  }
}
