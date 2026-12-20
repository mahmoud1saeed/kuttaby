import 'package:equatable/equatable.dart';

import 'note_category.dart';

class StudentNote extends Equatable {
  const StudentNote({
    required this.id,
    required this.studentId,
    required this.content,
    required this.category,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int studentId;
  final String content;
  final NoteCategory category;
  final DateTime createdAt;
  final DateTime updatedAt;

  StudentNote copyWith({
    int? id,
    int? studentId,
    String? content,
    NoteCategory? category,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return StudentNote(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      content: content ?? this.content,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    studentId,
    content,
    category,
    createdAt,
    updatedAt,
  ];
}
