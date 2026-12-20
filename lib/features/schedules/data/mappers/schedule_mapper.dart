import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/schedule.dart';
import '../../domain/entities/schedule_category.dart';

abstract final class ScheduleMapper {
  static Schedule toEntity(ScheduleRow row) {
    final days = row.days
        .split(',')
        .map((d) => d.trim())
        .where((d) => d.isNotEmpty)
        .toList();

    return Schedule(
      id: row.id,
      name: row.name,
      category: ScheduleCategory.fromValue(row.category),
      days: days,
      startTime: row.startTime,
      endTime: row.endTime,
      description: row.description,
      isActive: row.isActive,
    );
  }

  static SchedulesTableCompanion toInsertCompanion({
    required String name,
    required ScheduleCategory category,
    required List<String> days,
    required String startTime,
    required String endTime,
    String? description,
  }) {
    return SchedulesTableCompanion.insert(
      name: name,
      category: category.value,
      days: days.join(','),
      startTime: startTime,
      endTime: endTime,
      description: Value(description),
    );
  }

  static SchedulesTableCompanion toUpdateCompanion(Schedule schedule) {
    return SchedulesTableCompanion(
      id: Value(schedule.id),
      name: Value(schedule.name),
      category: Value(schedule.category.value),
      days: Value(schedule.days.join(',')),
      startTime: Value(schedule.startTime),
      endTime: Value(schedule.endTime),
      description: Value(schedule.description),
      isActive: Value(schedule.isActive),
    );
  }
}
