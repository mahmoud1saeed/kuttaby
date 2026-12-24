import 'package:flutter/material.dart';

import '../../../student_notes/domain/entities/student_note.dart';
import '../../../student_notes/presentation/widgets/note_category_badge.dart';

class DashboardLatestNotes extends StatelessWidget {
  const DashboardLatestNotes({
    required this.notes,
    required this.onNoteTap,
    this.studentNames = const {},
    super.key,
  });

  final List<StudentNote> notes;
  final Map<int, String> studentNames;
  final ValueChanged<StudentNote> onNoteTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'أحدث الملاحظات',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        if (notes.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'لا توجد ملاحظات مسجلة حتى الآن.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          )
        else
          ...notes.map((note) {
            final studentName = studentNames[note.studentId];
            final hasName = studentName != null && studentName.isNotEmpty;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => onNoteTap(note),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (hasName) ...[
                                Text(
                                  studentName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: scheme.onSurface,
                                  ),
                                ),
                                const SizedBox(height: 4),
                              ],
                              Text(
                                note.content,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: hasName
                                      ? scheme.onSurfaceVariant
                                      : scheme.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        NoteCategoryBadge(category: note.category),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
      ],
    );
  }
}
