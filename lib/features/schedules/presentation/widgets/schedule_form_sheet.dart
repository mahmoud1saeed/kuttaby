import 'package:flutter/material.dart';

import '../../domain/entities/schedule.dart';
import '../../domain/entities/schedule_category.dart';
import 'schedule_form_fields.dart';

typedef ScheduleFormSubmit = Future<String?> Function({
  required String name,
  required ScheduleCategory category,
  required List<String> days,
  required String startTime,
  required String endTime,
  String? description,
});

class ScheduleFormSheet extends StatefulWidget {
  const ScheduleFormSheet({
    required this.onSubmit,
    this.initialSchedule,
    super.key,
  });

  final Schedule? initialSchedule;
  final ScheduleFormSubmit onSubmit;

  @override
  State<ScheduleFormSheet> createState() => _ScheduleFormSheetState();
}

class _ScheduleFormSheetState extends State<ScheduleFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late String _startTime;
  late String _endTime;
  late ScheduleCategory _category;
  late List<String> _days;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialSchedule;
    _nameCtrl = TextEditingController(text: initial?.name ?? '');
    _startTime = initial?.startTime ?? '16:00';
    _endTime = initial?.endTime ?? '18:00';
    _descCtrl = TextEditingController(text: initial?.description ?? '');
    _category = initial?.category ?? ScheduleCategory.boys;
    _days = List<String>.from(
      initial?.days ?? ['السبت', 'الإثنين', 'الأربعاء'],
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    final message = await widget.onSubmit(
      name: _nameCtrl.text,
      category: _category,
      days: _days,
      startTime: _startTime,
      endTime: _endTime,
      description: _descCtrl.text,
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
    final isEdit = widget.initialSchedule != null;
    final bottom = MediaQuery.of(context).viewInsets.bottom + 20;
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 8, 16, bottom),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  isEdit ? 'تعديل الموعد' : 'إضافة موعد جديد',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                ScheduleFormFields(
                  nameController: _nameCtrl,
                  startTime: _startTime,
                  endTime: _endTime,
                  descriptionController: _descCtrl,
                  category: _category,
                  days: _days,
                  onCategoryChanged: (v) => setState(() => _category = v),
                  onStartTimeChanged: (v) => setState(() => _startTime = v),
                  onEndTimeChanged: (v) => setState(() => _endTime = v),
                  onDaysChanged: (days) => setState(() => _days = days),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _saving ? null : _submit,
                  child: Text(isEdit ? 'حفظ التعديلات' : 'إضافة الموعد'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
