import 'package:flutter/material.dart';

import '../../../student_notes/domain/entities/student_note.dart';
import '../../../student_notes/presentation/widgets/note_category_badge.dart';

class DashboardLatestNotes extends StatelessWidget {
  const DashboardLatestNotes({
    required this.notes,
    required this.onNoteTap,
    super.key,
  });

  final List<StudentNote> notes;
  final ValueChanged<StudentNote> onNoteTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('أحدث الملاحظات', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        if (notes.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('لا توجد ملاحظات مسجلة حتى الآن.'),
            ),
          )
        else
          ...notes.map(
            (note) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  onTap: () => onNoteTap(note),
                  title: Text(
                    note.content,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: NoteCategoryBadge(category: note.category),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
