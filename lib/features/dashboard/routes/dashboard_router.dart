import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/dashboard/screens/dashboard_screen.dart';

final dashboardRouter = GoRoute(
  path: '/dashboard',
  parentNavigatorKey: dashboardShellNavigatorKey,
  builder: (context, state) => const DashboardScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final dashboardRouterWeb = GoRoute(
  path: '/dashboard',
  builder: (context, state) => const DashboardScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
