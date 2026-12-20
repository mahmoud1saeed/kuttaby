import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/attendance_enums.dart';

class AttendanceStudentRow extends StatelessWidget {
  const AttendanceStudentRow({
    required this.studentName,
    required this.status,
    required this.isActive,
    required this.onChanged,
    super.key,
  });

  final String studentName;
  final AttendanceStatus status;
  final bool isActive;
  final ValueChanged<AttendanceStatus> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    studentName,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                if (!isActive)
                  const Text(
                    'مؤرشف',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                for (final option in AttendanceStatus.values)
                  Expanded(
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(
                        end: option == AttendanceStatus.excused ? 0 : 6,
                      ),
                      child: SizedBox(
                        height: 44,
                        child: ChoiceChip(
                          label: Center(
                            child: Text(
                              option.labelAr,
                              style: TextStyle(color: _selectedOnColor(option)),
                            ),
                          ),
                          selected: status == option,
                          selectedColor: _selectedColor(option),
                          showCheckmark: false,
                          onSelected: (_) => onChanged(option),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Color _selectedColor(AttendanceStatus status) => switch (status) {
    AttendanceStatus.present => AppColors.primaryLight,
    AttendanceStatus.absent => AppColors.errorLight,
    AttendanceStatus.excused => AppColors.secondaryLight,
  };
  static Color _selectedOnColor(AttendanceStatus status) => switch (status) {
    AttendanceStatus.present => AppColors.primary,
    AttendanceStatus.absent => AppColors.error,
    AttendanceStatus.excused => AppColors.secondary,
  };
}
