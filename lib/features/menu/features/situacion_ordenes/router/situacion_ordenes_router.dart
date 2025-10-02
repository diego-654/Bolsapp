import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/screens/orden_renta_fija_screen.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/screens/orden_renta_variable_screen.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/screens/situacion_ordenes_screen.dart';

final situacionOrdenesRouter = GoRoute(
  path: '/situacion-ordenes',
  builder: (context, state) => const SituacionOrdenesScreen(),
  parentNavigatorKey: rootNavigatorKey,
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final ordenRentaFijaRouter = GoRoute(
  path: '/orden-renta-fija',
  builder: (context, state) => const OrdenRentaFijaScreen(),
  parentNavigatorKey: rootNavigatorKey,
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final ordenRentaVariableRouter = GoRoute(
  path: '/orden-renta-variable',
  builder: (context, state) => const OrdenRentaVariableScreen(),
  parentNavigatorKey: rootNavigatorKey,
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final ordenRentaFijaRouterWeb = GoRoute(
  path: '/orden-renta-fija',
  builder: (context, state) => const OrdenRentaFijaScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final ordenRentaVariableRouterWeb = GoRoute(
  path: '/orden-renta-variable',
  builder: (context, state) => const OrdenRentaVariableScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
