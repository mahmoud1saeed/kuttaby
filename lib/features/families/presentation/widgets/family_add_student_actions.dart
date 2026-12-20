import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../students/presentation/widgets/student_form_sheet.dart';
import '../cubit/families_cubit.dart';
import '../cubit/family_add_student_cubit.dart';
import 'link_existing_student_sheet.dart';

Future<void> showFamilyAddStudentSheet(
  BuildContext context, {
  required int familyId,
}) async {
  final choice = await showModalBottomSheet<String>(
    context: context,
    builder: (sheetCtx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.link_rounded),
            title: const Text('ربط طالب حالي'),
            subtitle: const Text('اختر من الطلاب غير المرتبطين بعائلة'),
            onTap: () => Navigator.of(sheetCtx).pop('link'),
          ),
          ListTile(
            leading: const Icon(Icons.person_add_alt_1_rounded),
            title: const Text('إضافة طالب جديد'),
            subtitle: const Text('إنشاء طالب جديد مرتبط بهذه العائلة تلقائيًا'),
            onTap: () => Navigator.of(sheetCtx).pop('create'),
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
  if (choice == null || !context.mounted) return;

  final addCubit = context.read<FamilyAddStudentCubit>();
  final familiesCubit = context.read<FamiliesCubit>();
  await addCubit.loadOptions();
  if (!context.mounted) return;
  final state = addCubit.state;

  if (choice == 'link') {
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => LinkExistingStudentSheet(
        students: state.unlinkedStudents,
        onLink: (studentId) =>
            addCubit.linkStudent(studentId: studentId, familyId: familyId),
      ),
    );
  } else {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => StudentFormSheet(
        initialFamilyId: familyId,
        schedules: state.schedules,
        families: state.families,
        plans: state.plans,
        onSubmit: addCubit.createStudent,
      ),
    );
  }
  if (context.mounted) {
    await familiesCubit.loadFamilyDetail(familyId, showLoading: false);
    await familiesCubit.loadFamilies(showLoading: false);
  }
}
