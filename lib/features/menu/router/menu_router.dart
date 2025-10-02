import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/features/menu/screens/menu_screen.dart';

final menuRouter = GoRoute(
  path: '/menu',
  builder: (context, state) => const MenuScreen(),
);

final menuDashboardRouter = GoRoute(
  path: '/menu-dashboard',
  builder: (context, state) => const MenuScreen(),
);

final menuRouterWeb = GoRoute(
  path: '/menu',
  redirect: (context, state) {
    return '/dashboard';
  },
);

final menuDashboardRouterWeb = GoRoute(
  path: '/menu-dashboard',
  redirect: (context, state) {
    return '/dashboard';
  },
);
