import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/screens/fondos_screen.dart';

final fondosRouter = GoRoute(
  path: '/fondos',
  builder: (context, state) => const FondosScreen(),
  parentNavigatorKey: rootNavigatorKey,
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final fondosRouterWeb = GoRoute(
  path: '/fondos',
  builder: (context, state) => const FondosScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
