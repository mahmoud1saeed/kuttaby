import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/achievements/presentation/cubit/student_achievements_cubit.dart';
import '../../features/attendance/presentation/cubit/student_attendance_cubit.dart';
import '../../features/families/presentation/cubit/families_cubit.dart';
import '../../features/families/presentation/cubit/family_add_student_cubit.dart';
import '../../features/families/presentation/pages/family_detail_page.dart';
import '../../features/payments/presentation/cubit/family_payments_cubit.dart';
import '../../features/payments/presentation/cubit/student_payments_cubit.dart';
import '../../features/student_notes/presentation/cubit/student_notes_cubit.dart';
import '../../features/student_progress/presentation/cubit/student_progress_cubit.dart';
import '../../features/students/presentation/cubit/student_profile_cubit.dart';
import '../../features/students/presentation/cubit/students_cubit.dart';
import '../../features/students/presentation/pages/student_profile_page.dart';
import '../../features/students/presentation/pages/students_hub_page.dart';
import '../di/injection_container.dart';
import 'app_routes.dart';
import 'route_error_page.dart';

StatefulShellBranch buildStudentsBranch(
  GlobalKey<NavigatorState> rootNavigatorKey,
) {
  return StatefulShellBranch(
    routes: [
      GoRoute(
        name: AppRoutes.studentsName,
        path: AppRoutes.studentsPath,
        builder: (_, _) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => sl<StudentsCubit>()..loadAll()),
            BlocProvider(create: (_) => sl<FamiliesCubit>()..loadFamilies()),
          ],
          child: const StudentsHubPage(),
        ),
        routes: [
          GoRoute(
            name: AppRoutes.studentProfileName,
            path: AppRoutes.studentProfilePath,
            parentNavigatorKey: rootNavigatorKey,
            builder: (_, state) {
              final id = int.tryParse(state.pathParameters['studentId'] ?? '');
              if (id == null) {
                return const RouteErrorPage(message: 'معرف الطالب غير صالح.');
              }
              return MultiBlocProvider(
                providers: [
                  BlocProvider(
                    create: (_) => sl<StudentProfileCubit>()..loadProfile(id),
                  ),
                  BlocProvider(
                    create: (_) => sl<StudentNotesCubit>()..loadNotes(id),
                  ),
                  BlocProvider(
                    create: (_) =>
                        sl<StudentPaymentsCubit>()..loadStudentPayments(id),
                  ),
                  BlocProvider(
                    create: (_) => sl<StudentProgressCubit>()..loadProgress(id),
                  ),
                  BlocProvider(
                    create: (_) =>
                        sl<StudentAchievementsCubit>()..loadAchievements(id),
                  ),
                  BlocProvider(
                    create: (_) =>
                        sl<StudentAttendanceCubit>()..loadMonth(studentId: id),
                  ),
                ],
                child: StudentProfilePage(studentId: id),
              );
            },
          ),
          GoRoute(
            name: AppRoutes.familyDetailName,
            path: AppRoutes.familyDetailPath,
            parentNavigatorKey: rootNavigatorKey,
            builder: (_, state) {
              final id = int.tryParse(state.pathParameters['familyId'] ?? '');
              if (id == null) {
                return const RouteErrorPage(message: 'معرف العائلة غير صالح.');
              }
              return MultiBlocProvider(
                providers: [
                  BlocProvider(
                    create: (_) => sl<FamiliesCubit>()..loadFamilyDetail(id),
                  ),
                  BlocProvider(create: (_) => sl<FamilyAddStudentCubit>()),
                  BlocProvider(
                    create: (_) =>
                        sl<FamilyPaymentsCubit>()..loadFamilyMonth(id),
                  ),
                ],
                child: FamilyDetailPage(familyId: id),
              );
            },
          ),
        ],
      ),
    ],
  );
}
