import 'package:flutter/material.dart';

import '../../../students/domain/entities/student.dart';

class LinkExistingStudentSheet extends StatefulWidget {
  const LinkExistingStudentSheet({
    required this.students,
    required this.onLink,
    super.key,
  });

  final List<Student> students;
  final Future<String?> Function(int studentId) onLink;

  @override
  State<LinkExistingStudentSheet> createState() =>
      _LinkExistingStudentSheetState();
}

class _LinkExistingStudentSheetState extends State<LinkExistingStudentSheet> {
  String _query = '';
  bool _saving = false;
  String? _error;

  Future<void> _select(Student student) async {
    setState(() {
      _saving = true;
      _error = null;
    });
    final message = await widget.onLink(student.id);
    if (!mounted) return;
    if (message == null) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _saving = false;
      _error = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim();
    final filtered = q.isEmpty
        ? widget.students
        : widget.students.where((s) => s.name.contains(q)).toList();

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.6,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'ربط طالب حالي بالعائلة',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              TextField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'ابحث باسم الطالب...',
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: 8),
              Expanded(
                child: filtered.isEmpty
                    ? const Center(
                        child: Text(
                          'لا يوجد طلاب غير مرتبطين بعائلة حاليًا.',
                          textAlign: TextAlign.center,
                        ),
                      )
                    : ListView.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (_, index) {
                          final student = filtered[index];
                          return ListTile(
                            leading: const Icon(Icons.person_outline),
                            title: Text(student.name),
                            subtitle: student.phone == null
                                ? null
                                : Text(student.phone!),
                            trailing: const Icon(Icons.link_rounded),
                            onTap: _saving ? null : () => _select(student),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
