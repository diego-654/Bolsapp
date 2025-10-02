import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/screens/polizas_screen.dart';

final polizasRouter = GoRoute(
  path: '/polizas',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const PolizasScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final polizasRouterWeb = GoRoute(
  path: '/polizas',
  builder: (context, state) => const PolizasScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
