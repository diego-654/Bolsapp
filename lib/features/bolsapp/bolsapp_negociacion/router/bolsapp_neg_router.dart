import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/screens/international/bolsapp_buscador.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/screens/international/bolsapp_detalle.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/screens/international/bolsapp_ingreso.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/screens/international/bolsapp_orden_exito.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/screens/local/bolsapp_buscador.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/screens/local/bolsapp_detalle.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/screens/local/bolsapp_ingreso.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/screens/bolsapp_neg_screen.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/screens/local/bolsapp_orden_exito.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/screens/historico_ord_screen.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/screens/ordenes_vig_screen.dart';

final bolsappNegociacionRouter = GoRoute(
  path: '/bolsapp-negociacion',
  parentNavigatorKey: bolsappShellNavigatorKey,
  builder: (context, state) => const BolsappNegScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final bolsappCompraVentaLocal = GoRoute(
  path: '/bolsapp-compra-venta-local',
  routes: [
    GoRoute(
      path: 'buscador-local',
      builder: (context, state) => const BolsappBuscadorLocalScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'detalle-valor-local',
      builder: (context, state) => const BolsappDetalleLocalScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'ingreso-orden-local',
      builder: (context, state) => const BolsappIngresoOrdenLocalScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'orden-exito-local',
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => const BolsappOrdenExitoLocalScreen(),
    )
  ],
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final bolsappCompraVentaInternational = GoRoute(
  path: '/bolsapp-compra-venta-internacional',
  routes: [
    GoRoute(
      path: 'buscador-internacional',
      builder: (context, state) => const BolsappBuscadorInternationalScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'detalle-valor-internacional',
      builder: (context, state) => const BolsappDetalleInternationalScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'ingreso-orden-internacional',
      builder: (context, state) =>
          const BolsappIngresoOrdenInternationalScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'orden-exito-internacional',
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => const BolsappOrdenExitoInternationalScreen(),
    )
  ],
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final bolsappOrdenesVigentes = GoRoute(
  path: '/ordenes-vig/:mode',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) {
    final modoCambio = state.pathParameters['mode'];
    return OrdenesVigScreen(
      modoCambio:
          modoCambio == 'local' ? ModoCambio.local : ModoCambio.internacional,
    );
  },
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final bolsappHistoricoOrdenes = GoRoute(
  path: '/historico-ord',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const HistoricOrdnScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
