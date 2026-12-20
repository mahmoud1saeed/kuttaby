import 'package:flutter/material.dart';

import '../../../../core/utils/month_year_helper.dart';
import '../../domain/entities/student_progress.dart';
import 'progress_level_selectors.dart';
import 'progress_text_fields.dart';

typedef ProgressFormSubmit = Future<String?> Function(StudentProgress draft);

class StudentProgressFormSheet extends StatefulWidget {
  const StudentProgressFormSheet({
    required this.levels,
    required this.onSubmit,
    super.key,
  });

  final List<String> levels;
  final ProgressFormSubmit onSubmit;

  @override
  State<StudentProgressFormSheet> createState() =>
      _StudentProgressFormSheetState();
}

class _StudentProgressFormSheetState extends State<StudentProgressFormSheet> {
  final _strengthsController = TextEditingController();
  final _improvementController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  String? _memorization;
  String? _tajweed;
  String? _reading;
  String? _behavior;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _strengthsController.dispose();
    _improvementController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _submit() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    final message = await widget.onSubmit(
      StudentProgress(
        id: 0,
        studentId: 0,
        date: MonthYearHelper.dateToIso(_selectedDate),
        memorizationLevel: _memorization,
        tajweedLevel: _tajweed,
        readingLevel: _reading,
        behaviorLevel: _behavior,
        strengths: _strengthsController.text,
        improvementAreas: _improvementController.text,
        notes: _notesController.text,
      ),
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
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  'إضافة متابعة تعليمية',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.calendar_today_outlined, size: 16),
                  label: Text(MonthYearHelper.dateToIso(_selectedDate)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ProgressLevelSelectors(
              levels: widget.levels,
              memorization: _memorization,
              tajweed: _tajweed,
              reading: _reading,
              behavior: _behavior,
              onMemorizationChanged: (v) => setState(() => _memorization = v),
              onTajweedChanged: (v) => setState(() => _tajweed = v),
              onReadingChanged: (v) => setState(() => _reading = v),
              onBehaviorChanged: (v) => setState(() => _behavior = v),
            ),
            const SizedBox(height: 12),
            ProgressTextFields(
              strengthsController: _strengthsController,
              improvementController: _improvementController,
              notesController: _notesController,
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
              child: const Text('حفظ المتابعة'),
            ),
          ],
        ),
      ),
    );
  }
}
