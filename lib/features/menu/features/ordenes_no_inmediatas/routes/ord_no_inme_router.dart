import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/screens/detalle_valor.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/screens/ingreso_orden.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/screens/orden_exito.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/screens/ordn_inme_buscador.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/screens/ordn_inme_ingreso.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/screens/ordn_inme_term_cond.dart';

final ordenesNoInmeRouter = GoRoute(
  path: '/ord-no-inme',
  parentNavigatorKey: rootNavigatorKey,
  routes: [
    GoRoute(
      path: 'term-cond',
      builder: (context, state) => const OrdNInmeTermCondScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'ingreso',
      builder: (context, state) => const OrdnInmeIngresoScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'buscador',
      builder: (context, state) => const OrdNInmeBuscadorScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'detalle-valor',
      builder: (context, state) => const DetalleValorScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'ingreso-orden',
      builder: (context, state) => const IngresoOrdenScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'orden-exito',
      builder: (context, state) => const OrdenExitoScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
  ],
  redirect: (context, state) {
    return null;
  },
);

final ordenesNoInmeRouterWeb = GoRoute(
  path: '/ord-no-inme',
  routes: [
    GoRoute(
      path: 'buscador',
      builder: (context, state) => const OrdNInmeBuscadorScreen(),
    ),
    GoRoute(
      path: 'ingreso-orden',
      builder: (context, state) => const IngresoOrdenScreen(),
    ),
    GoRoute(
      path: 'term-cond',
      redirect: (context, state) {
        return '/ord-no-inme/buscador';
      },
    ),
    GoRoute(
      path: 'detalle-valor',
      redirect: (context, state) {
        return '/ord-no-inme/buscador';
      },
    ),
    GoRoute(
      path: 'ingreso',
      redirect: (context, state) {
        return '/ord-no-inme/buscador';
      },
    ),
    GoRoute(
      path: 'orden-exito',
      redirect: (context, state) {
        return '/ord-no-inme/buscador';
      },
    ),
  ],
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
