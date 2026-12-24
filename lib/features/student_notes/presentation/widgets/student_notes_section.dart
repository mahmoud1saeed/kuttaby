import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/student_note.dart';
import '../cubit/student_notes_cubit.dart';
import '../cubit/student_notes_state.dart';
import 'student_note_card.dart';
import 'student_note_form_sheet.dart';

class StudentNotesSection extends StatelessWidget {
  const StudentNotesSection({required this.studentId, super.key});

  final int studentId;

  Future<void> _openForm(BuildContext context, [StudentNote? note]) async {
    final cubit = context.read<StudentNotesCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => StudentNoteFormSheet(
        initialNote: note,
        onSubmit: (content, category) {
          if (note == null) {
            return cubit.addNote(
              studentId: studentId,
              content: content,
              category: category,
            );
          }
          return cubit.updateNote(
            note.copyWith(content: content, category: category),
          );
        },
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, StudentNote note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف الملاحظة'),
        content: const Text('هل تريد حذف هذه الملاحظة نهائيًا؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await context.read<StudentNotesCubit>().deleteNote(
        studentId: studentId,
        noteId: note.id,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                'الملاحظات',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () => _openForm(context),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('إضافة'),
              ),
            ],
          ),
          BlocBuilder<StudentNotesCubit, StudentNotesState>(
            builder: (context, state) {
              if (state.status == StudentNotesStatus.loading) {
                return const Padding(
                  padding: EdgeInsets.all(12),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (state.status == StudentNotesStatus.error) {
                return Text(state.errorMessage ?? 'تعذر تحميل الملاحظات');
              }
              if (state.notes.isEmpty) {
                return Text(
                  'لا توجد ملاحظات مسجلة',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                );
              }
              return Column(
                children: state.notes
                    .map(
                      (note) => Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: StudentNoteCard(
                          note: note,
                          onEdit: () => _openForm(context, note),
                          onDelete: () => _confirmDelete(context, note),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
