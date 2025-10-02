import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/screens/cambipoint_editar_selector_destino_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/screens/cambipoint_editar_selector_origen_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/screens/cambipoint_filtro_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/screens/cambipoint_operacion_detalle_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/screens/cambipoint_operaciones_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/screens/cambipoint_repetir_operacion_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/screens/filtros-screens/cambipoint_filtro_estado_screeen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/screens/filtros-screens/cambipoint_filtro_fecha_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/screens/filtros-screens/cambipoint_filtro_tipo_screen.dart';

final cambipointOperacionesRouter = GoRoute(
  path: '/cambipoint-operaciones',
  parentNavigatorKey: cambipointShellNavigatorKey,
  builder: (context, state) => const CambipointOperacionesScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointOperacionDetalleRouter = GoRoute(
  path: '/cambipoint-operacion-detalle',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointOperacionDetalleScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointRepetirOperacionRouter = GoRoute(
  path: '/cambipoint-repetir-operacion',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointRepetirOperacionScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointEditarSelectorOrigenRouter = GoRoute(
  path: '/cambipoint-editar-selector-origen',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointEditarSelectorOrigenScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointEditarSelectorDestinoRouter = GoRoute(
  path: '/cambipoint-editar-selector-destino',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointEditarSelectorDestinoScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointFiltroRouter = GoRoute(
  path: '/cambipoint-filtro-operaciones',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointFiltroScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointFiltroFechaRouter = GoRoute(
  path: '/cambipoint-filtro-fecha',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointFiltroFechaScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointFiltroTipoRouter = GoRoute(
  path: '/cambipoint-filtro-tipo',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointFiltroTipoScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointFiltroEstadoRouter = GoRoute(
  path: '/cambipoint-filtro-estado',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointFiltroEstadoScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);