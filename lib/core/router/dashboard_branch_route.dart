import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/attendance/presentation/cubit/attendance_cubit.dart';
import '../../features/attendance/presentation/cubit/past_sessions_cubit.dart';
import '../../features/attendance/presentation/pages/attendance_page.dart';
import '../../features/attendance/presentation/pages/past_sessions_page.dart';
import '../../features/dashboard/presentation/cubit/dashboard_cubit.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../di/injection_container.dart';
import '../utils/month_year_helper.dart';
import 'app_routes.dart';
import 'route_error_page.dart';

StatefulShellBranch buildDashboardBranch(
  GlobalKey<NavigatorState> rootNavigatorKey,
) {
  return StatefulShellBranch(
    routes: [
      GoRoute(
        name: AppRoutes.dashboardName,
        path: AppRoutes.dashboardPath,
        builder: (_, _) => BlocProvider(
          create: (_) => sl<DashboardCubit>()..loadDashboard(),
          child: const DashboardPage(),
        ),
        routes: [
          GoRoute(
            name: AppRoutes.attendanceName,
            path: AppRoutes.attendancePath,
            parentNavigatorKey: rootNavigatorKey,
            builder: (_, state) {
              final scheduleId = int.tryParse(
                state.pathParameters['scheduleId'] ?? '',
              );
              if (scheduleId == null) {
                return const RouteErrorPage(message: 'معرف الموعد غير صالح.');
              }
              final dateParam = state.uri.queryParameters['date'];
              final initialDate = (dateParam != null && dateParam.length == 10)
                  ? dateParam
                  : MonthYearHelper.dateToIso(DateTime.now());
              return BlocProvider(
                create: (_) =>
                    sl<AttendanceCubit>()
                      ..load(scheduleId: scheduleId, date: initialDate),
                child: AttendancePage(scheduleId: scheduleId),
              );
            },
            routes: [
              GoRoute(
                name: AppRoutes.pastSessionsName,
                path: AppRoutes.pastSessionsPath,
                parentNavigatorKey: rootNavigatorKey,
                builder: (_, state) {
                  final scheduleId = int.tryParse(
                    state.pathParameters['scheduleId'] ?? '',
                  );
                  if (scheduleId == null) {
                    return const RouteErrorPage(
                      message: 'معرف الموعد غير صالح.',
                    );
                  }
                  return BlocProvider(
                    create: (_) =>
                        sl<PastSessionsCubit>()..loadSessions(scheduleId),
                    child: const PastSessionsPage(),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
