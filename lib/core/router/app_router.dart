import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/achievements/presentation/cubit/distinguished_students_cubit.dart';
import '../../features/achievements/presentation/pages/distinguished_students_page.dart';
import '../../features/expenses/presentation/cubit/expenses_cubit.dart';
import '../../features/finance/presentation/cubit/finance_cubit.dart';
import '../../features/finance/presentation/pages/finance_page.dart';
import '../../features/payment_plans/presentation/cubit/payment_plans_cubit.dart';
import '../../features/payment_plans/presentation/pages/payment_plans_page.dart';
import '../../features/schedules/presentation/cubit/schedules_cubit.dart';
import '../../features/schedules/presentation/pages/schedules_page.dart';
import '../../features/settings/presentation/cubit/backup_cubit.dart';
import '../../features/settings/presentation/cubit/settings_cubit.dart';
import '../../features/settings/presentation/pages/backup_settings_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/settings/presentation/pages/whatsapp_templates_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../di/injection_container.dart';
import '../utils/month_year_helper.dart';
import 'app_routes.dart';
import 'app_shell_page.dart';
import 'dashboard_branch_route.dart';
import 'route_error_page.dart';
import 'students_branch_route.dart';

GoRouter createAppRouter() {
  final rootNavigatorKey = GlobalKey<NavigatorState>();
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.splashPath,
    errorBuilder: (_, state) =>
        RouteErrorPage(message: 'تعذر العثور على المسار: ${state.uri.path}'),
    routes: [
      GoRoute(
        name: AppRoutes.splashName,
        path: AppRoutes.splashPath,
        parentNavigatorKey: rootNavigatorKey,
        builder: (_, _) => const SplashPage(),
      ),
      GoRoute(
        name: AppRoutes.distinguishedStudentsName,
        path: AppRoutes.distinguishedStudentsPath,
        parentNavigatorKey: rootNavigatorKey,
        builder: (_, _) => BlocProvider(
          create: (_) => sl<DistinguishedStudentsCubit>()..load(),
          child: const DistinguishedStudentsPage(),
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, navigationShell) =>
            AppShellPage(navigationShell: navigationShell),
        branches: [
          buildDashboardBranch(rootNavigatorKey),
          buildStudentsBranch(rootNavigatorKey),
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
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => BlocProvider(
                      create: (_) => sl<SchedulesCubit>()..loadSchedules(),
                      child: const SchedulesPage(),
                    ),
                  ),
                  GoRoute(
                    name: AppRoutes.paymentPlansName,
                    path: AppRoutes.paymentPlansPath,
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => BlocProvider(
                      create: (_) => sl<PaymentPlansCubit>()..loadPlans(),
                      child: const PaymentPlansPage(),
                    ),
                  ),
                  GoRoute(
                    name: AppRoutes.whatsappTemplatesName,
                    path: AppRoutes.whatsappTemplatesPath,
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => BlocProvider(
                      create: (_) => sl<SettingsCubit>(),
                      child: const WhatsappTemplatesPage(),
                    ),
                  ),
                  GoRoute(
                    name: AppRoutes.backupSettingsName,
                    path: AppRoutes.backupSettingsPath,
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (_, _) => BlocProvider(
                      create: (_) => sl<BackupCubit>()..load(),
                      child: const BackupSettingsPage(),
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
