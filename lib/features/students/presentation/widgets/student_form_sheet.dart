import 'package:flutter/material.dart';

import '../../../families/domain/entities/family_with_members.dart';
import '../../../payment_plans/domain/entities/payment_plan.dart';
import '../../../schedules/domain/entities/schedule.dart';
import '../../domain/entities/student.dart';
import '../../domain/entities/student_enums.dart';
import 'student_form_controllers.dart';
import 'student_form_fields.dart';
import 'student_form_footer.dart';
import 'student_form_submit.dart';

export 'student_form_submit.dart';

class StudentFormSheet extends StatefulWidget {
  const StudentFormSheet({
    required this.schedules,
    required this.families,
    required this.plans,
    required this.onSubmit,
    this.initialStudent,
    this.initialFamilyId,
    super.key,
  });

  final Student? initialStudent;
  final int? initialFamilyId;
  final List<Schedule> schedules;
  final List<FamilyWithMembers> families;
  final List<PaymentPlan> plans;
  final StudentFormSubmit onSubmit;

  @override
  State<StudentFormSheet> createState() => _StudentFormSheetState();
}

class _StudentFormSheetState extends State<StudentFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final StudentFormControllers _ctrls;
  int? _scheduleId;
  int? _familyId;
  int? _planId;
  late FeeType _feeType;
  DiscountType? _discountType;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final s = widget.initialStudent;
    _ctrls = StudentFormControllers(s);
    _scheduleId =
        s?.scheduleId ??
        (widget.schedules.isNotEmpty ? widget.schedules.first.id : null);
    _familyId = s?.familyId ?? widget.initialFamilyId;
    _planId =
        s?.planId ?? (widget.plans.isNotEmpty ? widget.plans.first.id : null);
    _feeType = s?.feeType ?? FeeType.plan;
    _discountType = s?.discountType;
  }

  @override
  void dispose() {
    _ctrls.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    final message = await _ctrls.submitTo(
      onSubmit: widget.onSubmit,
      scheduleId: _scheduleId,
      familyId: _familyId,
      planId: _planId,
      feeType: _feeType,
      discountType: _discountType,
    );
    if (!mounted) return;
    if (message == null) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _saving = false;
      _error = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.initialStudent != null;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom + 24;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, bottomInset),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                isEdit ? 'تعديل بيانات الطالب' : 'إضافة طالب جديد',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              StudentFormFields(
                nameController: _ctrls.name,
                phoneController: _ctrls.phone,
                customAmountController: _ctrls.customAmount,
                discountValueController: _ctrls.discountValue,
                notesController: _ctrls.notes,
                joinDateController: _ctrls.joinDateText,
                onPickJoinDate: () => _ctrls.pickJoinDate(context),
                schedules: widget.schedules,
                families: widget.families,
                plans: widget.plans,
                scheduleId: _scheduleId,
                familyId: _familyId,
                planId: _planId,
                feeType: _feeType,
                discountType: _discountType,
                onScheduleChanged: (v) => setState(() => _scheduleId = v),
                onFamilyChanged: (v) => setState(() => _familyId = v),
                onPlanChanged: (v) => setState(() => _planId = v),
                onFeeTypeChanged: (v) => setState(() => _feeType = v),
                onDiscountTypeChanged: (v) => setState(() => _discountType = v),
              ),
              StudentFormFooter(
                isEdit: isEdit,
                saving: _saving,
                error: _error,
                onSubmit: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
