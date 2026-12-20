import 'package:flutter/material.dart';

import '../../../../core/utils/month_year_helper.dart';
import '../../domain/entities/achievement_type.dart';
import '../../domain/entities/riwayah_presets.dart';
import '../../domain/entities/student_achievement.dart';
import 'achievement_form_header.dart';
import 'riwayah_selector.dart';

typedef AchievementFormSubmit = Future<String?> Function({
  required AchievementType type,
  required String achievedDate,
  String? riwayah,
  String? notes,
});

class AchievementFormSheet extends StatefulWidget {
  const AchievementFormSheet({
    required this.onSubmit,
    this.initialAchievement,
    super.key,
  });

  final StudentAchievement? initialAchievement;
  final AchievementFormSubmit onSubmit;

  @override
  State<AchievementFormSheet> createState() => _AchievementFormSheetState();
}

class _AchievementFormSheetState extends State<AchievementFormSheet> {
  final _customRiwayahController = TextEditingController();
  final _notesController = TextEditingController();

  late AchievementType _type;
  late DateTime _selectedDate;
  String? _selectedPreset;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialAchievement;
    _type = initial?.type ?? AchievementType.khatmah;
    _selectedDate =
        DateTime.tryParse(initial?.achievedDate ?? '') ?? DateTime.now();
    final riwayah = initial?.riwayah?.trim();
    if (riwayah != null && riwayah.isNotEmpty) {
      RiwayahPresets.all.contains(riwayah)
          ? _selectedPreset = riwayah
          : _customRiwayahController.text = riwayah;
    }
    _notesController.text = initial?.notes ?? '';
  }

  @override
  void dispose() {
    _customRiwayahController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1990),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _submit() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    final customText = _customRiwayahController.text.trim();
    final error = await widget.onSubmit(
      type: _type,
      achievedDate: MonthYearHelper.dateToIso(_selectedDate),
      riwayah: customText.isNotEmpty ? customText : _selectedPreset,
      notes: _notesController.text,
    );
    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _saving = false;
      _error = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialAchievement != null;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom + 24;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, bottomInset),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AchievementFormHeader(
              isEditing: isEditing,
              selectedDate: _selectedDate,
              selectedType: _type,
              onPickDate: _pickDate,
              onTypeChanged: (next) => setState(() => _type = next),
            ),
            const SizedBox(height: 14),
            RiwayahSelector(
              selectedPreset: _selectedPreset,
              customController: _customRiwayahController,
              onPresetSelected: (value) => setState(() {
                _selectedPreset = value;
                if (value != null) _customRiwayahController.clear();
              }),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'ملاحظات (اختيارية)',
                hintText: 'مثال: إجازة بالسند المتصل...',
              ),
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
              child: Text(isEditing ? 'حفظ التعديلات' : 'حفظ الإنجاز'),
            ),
          ],
        ),
      ),
    );
  }
}
