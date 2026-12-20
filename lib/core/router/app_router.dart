import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/dashboard/presentation/cubit/dashboard_cubit.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/expenses/presentation/cubit/expenses_cubit.dart';
import '../../features/finance/presentation/cubit/finance_cubit.dart';
import '../../features/finance/presentation/pages/finance_page.dart';
import '../../features/payment_plans/presentation/cubit/payment_plans_cubit.dart';
import '../../features/payment_plans/presentation/pages/payment_plans_page.dart';
import '../../features/schedules/presentation/cubit/schedules_cubit.dart';
import '../../features/schedules/presentation/pages/schedules_page.dart';
import '../../features/settings/presentation/cubit/settings_cubit.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../di/injection_container.dart';
import '../utils/month_year_helper.dart';
import 'app_routes.dart';
import 'app_shell_page.dart';
import 'route_error_page.dart';
import 'students_branch_route.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

GoRouter createAppRouter() {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.dashboardPath,
    errorBuilder: (_, state) =>
        RouteErrorPage(message: 'تعذر العثور على المسار: ${state.uri.path}'),
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (_, _, navigationShell) =>
            AppShellPage(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: AppRoutes.dashboardName,
                path: AppRoutes.dashboardPath,
                builder: (_, _) => BlocProvider(
                  create: (_) => sl<DashboardCubit>()..loadDashboard(),
                  child: const DashboardPage(),
                ),
              ),
            ],
          ),
          buildStudentsBranch(_rootNavigatorKey),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: AppRoutes.financeName,
                path: AppRoutes.financePath,
                builder: (_, _) {
                  final month = MonthYearHelper.current();
                  return MultiBlocProvider(
                    providers: [
                      BlocProvider(
                        create: (_) => sl<FinanceCubit>()..loadMonth(month),
                      ),
                      BlocProvider(
                        create: (_) => sl<ExpensesCubit>()..loadMonth(month),
                      ),
                    ],
                    child: const FinancePage(),
                  );
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: AppRoutes.settingsName,
                path: AppRoutes.settingsPath,
                builder: (_, _) => BlocProvider(
                  create: (_) => sl<SettingsCubit>()..loadSettings(),
                  child: const SettingsPage(),
                ),
                routes: [
                  GoRoute(
                    name: AppRoutes.schedulesName,
                    path: AppRoutes.schedulesPath,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (_, _) => BlocProvider(
                      create: (_) => sl<SchedulesCubit>()..loadSchedules(),
                      child: const SchedulesPage(),
                    ),
                  ),
                  GoRoute(
                    name: AppRoutes.paymentPlansName,
                    path: AppRoutes.paymentPlansPath,
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (_, _) => BlocProvider(
                      create: (_) => sl<PaymentPlansCubit>()..loadPlans(),
                      child: const PaymentPlansPage(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
