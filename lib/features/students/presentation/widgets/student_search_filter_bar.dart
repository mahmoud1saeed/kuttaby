import 'package:flutter/material.dart';

import '../../../schedules/domain/entities/schedule.dart';
import '../../domain/entities/student_filter.dart';

class StudentSearchFilterBar extends StatelessWidget {
  const StudentSearchFilterBar({
    required this.filter,
    required this.schedules,
    required this.onChanged,
    super.key,
  });

  final StudentFilter filter;
  final List<Schedule> schedules;
  final ValueChanged<StudentFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            decoration: const InputDecoration(
              hintText: 'ابحث باسم الطالب أو رقم الهاتف...',
              prefixIcon: Icon(Icons.search_rounded),
            ),
            onChanged: (text) => onChanged(filter.copyWith(query: text)),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('النشطون'),
                  selected: filter.isActive == true,
                  onSelected: (_) => onChanged(filter.copyWith(isActive: true)),
                ),
                const SizedBox(width: 8),
                ...schedules.map(
                  (schedule) => Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: FilterChip(
                      label: Text(schedule.name),
                      selected: filter.scheduleId == schedule.id,
                      onSelected: (selected) => onChanged(
                        selected
                            ? filter.copyWith(scheduleId: schedule.id)
                            : filter.copyWith(clearSchedule: true),
                      ),
                    ),
                  ),
                ),
                ChoiceChip(
                  label: const Text('المؤرشفون'),
                  selected: filter.isActive == false,
                  onSelected: (_) =>
                      onChanged(filter.copyWith(isActive: false)),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('الكل'),
                  selected: filter.isActive == null,
                  onSelected: (_) =>
                      onChanged(filter.copyWith(clearActive: true)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
