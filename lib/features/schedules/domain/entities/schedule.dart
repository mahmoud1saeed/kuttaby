import 'package:equatable/equatable.dart';

import 'schedule_category.dart';

class Schedule extends Equatable {
  const Schedule({
    required this.id,
    required this.name,
    required this.category,
    required this.days,
    required this.startTime,
    required this.endTime,
    this.description,
    this.isActive = true,
  });

  final int id;
  final String name;
  final ScheduleCategory category;
  final List<String> days;
  final String startTime;
  final String endTime;
  final String? description;
  final bool isActive;

  Schedule copyWith({
    int? id,
    String? name,
    ScheduleCategory? category,
    List<String>? days,
    String? startTime,
    String? endTime,
    String? description,
    bool? isActive,
  }) {
    return Schedule(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      days: days ?? this.days,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    category,
    days,
    startTime,
    endTime,
    description,
    isActive,
  ];
}
