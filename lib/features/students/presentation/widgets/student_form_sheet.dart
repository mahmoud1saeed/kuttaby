import 'package:flutter/material.dart';

import '../../../families/domain/entities/family_with_members.dart';
import '../../../schedules/domain/entities/schedule.dart';
import '../../domain/entities/student.dart';
import '../../domain/entities/student_enums.dart';
import 'student_form_fields.dart';

typedef StudentFormSubmit = Future<String?> Function({
  required String name,
  required int scheduleId,
  String? phone,
  int? familyId,
  required FeeType feeType,
  double? customAmount,
  String? notes,
});

class StudentFormSheet extends StatefulWidget {
  const StudentFormSheet({
    required this.schedules,
    required this.families,
    required this.onSubmit,
    this.initialStudent,
    super.key,
  });

  final Student? initialStudent;
  final List<Schedule> schedules;
  final List<FamilyWithMembers> families;
  final StudentFormSubmit onSubmit;

  @override
  State<StudentFormSheet> createState() => _StudentFormSheetState();
}

class _StudentFormSheetState extends State<StudentFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _customAmountCtrl;
  late final TextEditingController _notesCtrl;
  int? _scheduleId;
  int? _familyId;
  late FeeType _feeType;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final s = widget.initialStudent;
    _nameCtrl = TextEditingController(text: s?.name ?? '');
    _phoneCtrl = TextEditingController(text: s?.phone ?? '');
    _customAmountCtrl = TextEditingController(
      text: s?.customAmount?.toString() ?? '',
    );
    _notesCtrl = TextEditingController(text: s?.notes ?? '');
    _scheduleId =
        s?.scheduleId ??
        (widget.schedules.isNotEmpty ? widget.schedules.first.id : null);
    _familyId = s?.familyId;
    _feeType = s?.feeType ?? FeeType.plan;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _customAmountCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false) || _scheduleId == null) {
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    final message = await widget.onSubmit(
      name: _nameCtrl.text,
      scheduleId: _scheduleId!,
      phone: _phoneCtrl.text,
      familyId: _familyId,
      feeType: _feeType,
      customAmount: double.tryParse(_customAmountCtrl.text.trim()),
      notes: _notesCtrl.text,
    );
    if (!mounted) return;
    if (message == null) {
      Navigator.of(context).pop();
    } else {
      setState(() {
        _saving = false;
        _error = message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.initialStudent != null;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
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
                nameController: _nameCtrl,
                phoneController: _phoneCtrl,
                customAmountController: _customAmountCtrl,
                notesController: _notesCtrl,
                schedules: widget.schedules,
                families: widget.families,
                scheduleId: _scheduleId,
                familyId: _familyId,
                feeType: _feeType,
                onScheduleChanged: (v) => setState(() => _scheduleId = v),
                onFamilyChanged: (v) => setState(() => _familyId = v),
                onFeeTypeChanged: (v) => setState(() => _feeType = v),
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _saving ? null : _submit,
                child: Text(isEdit ? 'حفظ التعديلات' : 'إضافة الطالب'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
