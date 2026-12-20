import 'package:flutter/material.dart';

import '../../domain/entities/note_category.dart';
import '../../domain/entities/student_note.dart';

typedef NoteFormSubmit = Future<String?> Function(
  String content,
  NoteCategory category,
);

class StudentNoteFormSheet extends StatefulWidget {
  const StudentNoteFormSheet({
    required this.onSubmit,
    this.initialNote,
    super.key,
  });

  final StudentNote? initialNote;
  final NoteFormSubmit onSubmit;

  @override
  State<StudentNoteFormSheet> createState() => _StudentNoteFormSheetState();
}

class _StudentNoteFormSheetState extends State<StudentNoteFormSheet> {
  late final TextEditingController _controller;
  late NoteCategory _category;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.initialNote?.content ?? '',
    );
    _category = widget.initialNote?.category ?? NoteCategory.general;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    final message = await widget.onSubmit(_controller.text, _category);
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
    final isEdit = widget.initialNote != null;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            isEdit ? 'تعديل الملاحظة' : 'إضافة ملاحظة سريعة',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: NoteCategory.values
                .map(
                  (c) => ChoiceChip(
                    label: Text(c.labelAr),
                    selected: _category == c,
                    onSelected: (_) => setState(() => _category = c),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            maxLines: 4,
            decoration: const InputDecoration(hintText: 'اكتب الملاحظة هنا...'),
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
            child: Text(isEdit ? 'حفظ التعديل' : 'حفظ الملاحظة'),
          ),
        ],
      ),
    );
  }
}
