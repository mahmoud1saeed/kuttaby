import 'package:flutter/material.dart';

import '../../domain/entities/family_with_members.dart';

class MergeFamiliesDialog extends StatefulWidget {
  const MergeFamiliesDialog({required this.families, super.key});

  final List<FamilyWithMembers> families;

  @override
  State<MergeFamiliesDialog> createState() => _MergeFamiliesDialogState();
}

class _MergeFamiliesDialogState extends State<MergeFamiliesDialog> {
  int? _sourceId;
  int? _targetId;

  @override
  void initState() {
    super.initState();
    if (widget.families.length >= 2) {
      _sourceId = widget.families[1].family.id;
      _targetId = widget.families[0].family.id;
    }
  }

  @override
  Widget build(BuildContext context) {
    final canMerge =
        _sourceId != null && _targetId != null && _sourceId != _targetId;
    final menuBg = Theme.of(context).colorScheme.surfaceContainerHigh;
    final menuRadius = BorderRadius.circular(16);

    return AlertDialog(
      title: const Text('دمج عائلتين'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'سيتم نقل جميع الأبناء من العائلة المصدر إلى العائلة الهدف وحذف العائلة المصدر بأمان.',
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            initialValue: _sourceId,
            isExpanded: true,
            borderRadius: menuRadius,
            dropdownColor: menuBg,
            elevation: 4,
            menuMaxHeight: 320,
            decoration: const InputDecoration(
              labelText: 'العائلة المصدر (تُدمج)',
            ),
            items: widget.families
                .map(
                  (f) => DropdownMenuItem(
                    value: f.family.id,
                    child: Text('${f.family.parentName} (${f.members.length})'),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _sourceId = v),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            initialValue: _targetId,
            isExpanded: true,
            borderRadius: menuRadius,
            dropdownColor: menuBg,
            elevation: 4,
            menuMaxHeight: 320,
            decoration: const InputDecoration(
              labelText: 'العائلة الهدف (تبقى)',
            ),
            items: widget.families
                .map(
                  (f) => DropdownMenuItem(
                    value: f.family.id,
                    child: Text('${f.family.parentName} (${f.members.length})'),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _targetId = v),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: canMerge
              ? () => Navigator.of(context).pop((_sourceId!, _targetId!))
              : null,
          child: const Text('تأكيد الدمج'),
        ),
      ],
    );
  }
}
