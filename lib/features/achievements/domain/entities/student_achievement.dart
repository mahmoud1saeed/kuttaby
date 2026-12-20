import 'package:equatable/equatable.dart';

import 'achievement_type.dart';

class StudentAchievement extends Equatable {
  const StudentAchievement({
    required this.id,
    required this.studentId,
    required this.type,
    required this.achievedDate,
    required this.createdAt,
    this.riwayah,
    this.notes,
  });

  final int id;
  final int studentId;
  final AchievementType type;
  final String? riwayah;
  final String achievedDate;
  final String? notes;
  final DateTime createdAt;

  String get badgeText {
    final trimmed = riwayah?.trim();
    if (trimmed == null || trimmed.isEmpty) return type.badgeLabelAr;
    return '${type.badgeLabelAr} • $trimmed';
  }

  StudentAchievement copyWith({
    int? id,
    int? studentId,
    AchievementType? type,
    String? riwayah,
    bool clearRiwayah = false,
    String? achievedDate,
    String? notes,
    bool clearNotes = false,
    DateTime? createdAt,
  }) => StudentAchievement(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    type: type ?? this.type,
    riwayah: clearRiwayah ? null : (riwayah ?? this.riwayah),
    achievedDate: achievedDate ?? this.achievedDate,
    notes: clearNotes ? null : (notes ?? this.notes),
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [
    id,
    studentId,
    type,
    riwayah,
    achievedDate,
    notes,
    createdAt,
  ];
}
