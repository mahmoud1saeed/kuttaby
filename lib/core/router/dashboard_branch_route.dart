import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/dashboard/presentation/cubit/dashboard_cubit.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../di/injection_container.dart';
import 'app_routes.dart';

StatefulShellBranch buildDashboardBranch() {
  return StatefulShellBranch(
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
  );
}
