import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/screens/acciones_screen.dart';

final accionesRouter = GoRoute(
  path: '/acciones',
  builder: (context, state) => const AccionesScreen(),
  parentNavigatorKey: rootNavigatorKey,
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final accionesRouterWeb = GoRoute(
  path: '/acciones',
  builder: (context, state) => const AccionesScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
