import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../cubit/distinguished_students_cubit.dart';
import '../cubit/distinguished_students_state.dart';
import '../widgets/distinguished_filter_bar.dart';
import '../widgets/distinguished_student_card.dart';

class DistinguishedStudentsPage extends StatelessWidget {
  const DistinguishedStudentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الخاتمون والمجازون')),
      body: BlocBuilder<DistinguishedStudentsCubit, DistinguishedStudentsState>(
        builder: (context, state) {
          final cubit = context.read<DistinguishedStudentsCubit>();
          return Column(
            children: [
              DistinguishedFilterBar(
                selectedType: state.selectedType,
                selectedRiwayah: state.selectedRiwayah,
                availableRiwayahs: state.availableRiwayahs,
                onTypeChanged: cubit.selectType,
                onRiwayahChanged: cubit.selectRiwayah,
              ),
              Expanded(
                child: state.status == DistinguishedStudentsStatus.loading
                    ? const Center(child: CircularProgressIndicator())
                    : state.status == DistinguishedStudentsStatus.error
                    ? Center(
                        child: Text(state.errorMessage ?? 'حدث خطأ في التحميل'),
                      )
                    : state.students.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Text(
                            'لا يوجد طلاب خاتمون أو مجازون مطابقون للتصفية الحالية.',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: cubit.load,
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                          itemCount: state.students.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final item = state.students[index];
                            return DistinguishedStudentCard(
                              student: item,
                              onTap: () async {
                                await context.pushNamed(
                                  AppRoutes.studentProfileName,
                                  pathParameters: {
                                    'studentId': '${item.studentId}',
                                  },
                                );
                                if (context.mounted) await cubit.load();
                              },
                            );
                          },
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
