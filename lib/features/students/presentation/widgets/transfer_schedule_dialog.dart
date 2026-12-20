import 'package:flutter/material.dart';

import '../../../schedules/domain/entities/schedule.dart';

class TransferScheduleDialog extends StatefulWidget {
  const TransferScheduleDialog({
    required this.currentScheduleId,
    required this.schedules,
    super.key,
  });

  final int? currentScheduleId;
  final List<Schedule> schedules;

  @override
  State<TransferScheduleDialog> createState() => _TransferScheduleDialogState();
}

class _TransferScheduleDialogState extends State<TransferScheduleDialog> {
  int? _selectedId;

  @override
  void initState() {
    super.initState();
    _selectedId = widget.currentScheduleId;
  }

  @override
  Widget build(BuildContext context) {
    final activeSchedules = widget.schedules
        .where((s) => s.isActive || s.id == widget.currentScheduleId)
        .toList();

    return AlertDialog(
      title: const Text('نقل الطالب لموعد آخر'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'سيتم نقل الطالب مع الحفاظ على كامل سجلاته التاريخية والمالية.',
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int?>(
            initialValue: activeSchedules.any((s) => s.id == _selectedId)
                ? _selectedId
                : null,
            isExpanded: true,
            borderRadius: BorderRadius.circular(16),
            dropdownColor: Theme.of(context).colorScheme.surfaceContainerHigh,
            elevation: 4,
            menuMaxHeight: 320,
            decoration: const InputDecoration(labelText: 'الموعد الجديد'),
            items: [
              const DropdownMenuItem<int?>(
                value: null,
                child: Text('بدون ميعاد'),
              ),
              ...activeSchedules.map(
                (s) => DropdownMenuItem<int?>(value: s.id, child: Text(s.name)),
              ),
            ],
            onChanged: (v) => setState(() => _selectedId = v),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: _selectedId == widget.currentScheduleId
              ? null
              : () => Navigator.of(context).pop((_selectedId,)),
          child: const Text('نقل'),
        ),
      ],
    );
  }
}
