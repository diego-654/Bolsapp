import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/mis_cuentas/screens/mi_cuenta_screen.dart';
import 'package:sab_bolsapp/features/mis_cuentas/screens/mis_cuentas_screen.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';

final misCuentasHomeRouter = GoRoute(
  path: '/mis-cuentas-home',
  builder: (context, state) => const MisCuentasScreen(
    routeType: MisCuentasRouteType.home,
  ),
);

final misCuentasDashboardRouter = GoRoute(
  path: '/mis-cuentas',
  builder: (context, state) => const MisCuentasScreen(
    routeType: MisCuentasRouteType.dashboard,
  ),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cuentaSolesRouter = GoRoute(
  path: '/mi-cuenta-soles',
  builder: (context, state) => const MiCuentaScreen(
    tipoMoneda: TipoMoneda.pen,
  ),
  parentNavigatorKey: rootNavigatorKey,
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cuentaDolaresRouter = GoRoute(
  path: '/mi-cuenta-dolares',
  builder: (context, state) => const MiCuentaScreen(
    tipoMoneda: TipoMoneda.usd,
  ),
  parentNavigatorKey: rootNavigatorKey,
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final misCuentasRouterWeb = GoRoute(
  path: '/mis-cuentas',
  builder: (context, state) => const MisCuentasScreen(
    routeType: MisCuentasRouteType.dashboard,
  ),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cuentaSolesRouterWeb = GoRoute(
  path: '/mi-cuenta-soles',
  builder: (context, state) => const MiCuentaScreen(
    tipoMoneda: TipoMoneda.pen,
  ),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cuentaDolaresRouterWeb = GoRoute(
  path: '/mi-cuenta-dolares',
  builder: (context, state) => const MiCuentaScreen(
    tipoMoneda: TipoMoneda.usd,
  ),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cuentaSolesDashboardRouterWeb = GoRoute(
  path: '/cuenta-soles-dashboard',
  builder: (context, state) => const MiCuentaScreen(
    tipoMoneda: TipoMoneda.pen,
  ),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cuentaDolaresDashboardRouterWeb = GoRoute(
  path: '/cuenta-dolares-dashboard',
  builder: (context, state) => const MiCuentaScreen(
    tipoMoneda: TipoMoneda.usd,
  ),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
