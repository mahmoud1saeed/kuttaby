import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../families/presentation/cubit/families_cubit.dart';
import '../cubit/students_cubit.dart';
import '../cubit/students_state.dart';
import '../widgets/student_list_card.dart';
import '../widgets/student_search_filter_bar.dart';

class StudentsTabView extends StatelessWidget {
  const StudentsTabView({required this.state, super.key});

  final StudentsState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StudentSearchFilterBar(
          filter: state.filter,
          schedules: state.schedules,
          onChanged: context.read<StudentsCubit>().updateFilter,
        ),
        Expanded(
          child: state.status == StudentsStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : state.status == StudentsStatus.error
              ? Center(child: Text(state.errorMessage ?? 'حدث خطأ'))
              : state.students.isEmpty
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
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                    itemCount: state.students.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final student = state.students[index];
                      return StudentListCard(
                        student: student,
                        scheduleName: state.scheduleNameFor(student.scheduleId),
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
