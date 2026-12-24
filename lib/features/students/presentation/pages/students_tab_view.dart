import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../families/presentation/cubit/families_cubit.dart';
import '../cubit/students_cubit.dart';
import '../cubit/students_state.dart';
import '../widgets/student_achievement_filter_chips.dart';
import '../widgets/student_list_card.dart';
import '../widgets/student_search_filter_bar.dart';

class StudentsTabView extends StatelessWidget {
  const StudentsTabView({required this.state, super.key});

  final StudentsState state;

  @override
  Widget build(BuildContext context) {
    final visibleStudents = state.filteredStudents;
    return Column(
      children: [
        StudentSearchFilterBar(
          filter: state.filter,
          schedules: state.schedules,
          onChanged: context.read<StudentsCubit>().updateFilter,
        ),
        StudentAchievementFilterChips(
          selectedType: state.achievementTypeFilter,
          onSelected: context.read<StudentsCubit>().setAchievementTypeFilter,
        ),
        Expanded(
          child: state.status == StudentsStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : state.status == StudentsStatus.error
              ? Center(child: Text(state.errorMessage ?? 'حدث خطأ'))
              : visibleStudents.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'لا يوجد طلاب مطابقون للبحث أو التصفية الحالية.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () => context.read<StudentsCubit>().loadAll(),
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                    itemCount: visibleStudents.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final student = visibleStudents[index];
                      return StudentListCard(
                        student: student,
                        scheduleName: state.scheduleNameFor(student.scheduleId),
                        achievements: state.achievementsFor(student.id),
                        onTap: () async {
                          await context.pushNamed(
                            AppRoutes.studentProfileName,
                            pathParameters: {
                              'studentId': student.id.toString(),
                            },
                          );
                          if (!context.mounted) return;
                          await context.read<StudentsCubit>().loadAll();
                          if (context.mounted) {
                            await context.read<FamiliesCubit>().loadFamilies();
                          }
                        },
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }
}
