import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../families/presentation/cubit/families_cubit.dart';
import '../../../families/presentation/pages/families_tab_view.dart';
import '../cubit/students_cubit.dart';
import '../cubit/students_state.dart';
import '../widgets/student_form_sheet.dart';
import 'students_tab_view.dart';

class StudentsHubPage extends StatelessWidget {
  const StudentsHubPage({super.key});

  Future<void> _openAddStudent(
    BuildContext context,
    StudentsState state,
  ) async {
    final activeSchedules = state.schedules.where((s) => s.isActive).toList();
    if (activeSchedules.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('أضف موعدًا واحدًا على الأقل من الإعدادات أولًا.'),
        ),
      );
      return;
    }
    final cubit = context.read<StudentsCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => StudentFormSheet(
        schedules: activeSchedules,
        families: state.families,
        plans: state.plans,
        onSubmit: cubit.createStudent,
      ),
    );
    if (context.mounted) {
      await context.read<FamiliesCubit>().loadFamilies();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: BlocBuilder<StudentsCubit, StudentsState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('الطلاب'),
              bottom: const TabBar(
                tabs: [
                  Tab(text: 'كل الطلاب'),
                  Tab(text: 'العائلات والإخوات'),
                ],
              ),
            ),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () => _openAddStudent(context, state),
              icon: const Icon(Icons.person_add_alt_1_rounded),
              label: const Text('إضافة طالب'),
            ),
            body: TabBarView(
              children: [
                StudentsTabView(state: state),
                const FamiliesTabView(),
              ],
            ),
          );
        },
      ),
    );
  }
}
