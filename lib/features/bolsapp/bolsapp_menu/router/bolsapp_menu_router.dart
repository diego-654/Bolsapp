import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_menu/contratacion/screens/contratacion_screen.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_menu/cuenta-seguridad/screens/cuenta_seguridad_screen.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_menu/reportes/screens/reportes_screen.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_menu/resumen_diario/screens/resumen_diario_screen.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_menu/screens/bolsapp_menu_screen.dart';

final bolsappMenuRouter = GoRoute(
  path: '/bolsapp-menu',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const BolsappMenuScreen(),
  routes: [
    GoRoute(
      path: 'resumen-diario',
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => const ResumenDiarioScreen(),
    ),
    GoRoute(
      path: 'cuenta-seguridad',
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => const CuentaSeguridadScreen(),
    ),
    GoRoute(
      path: 'reportes',
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => const ReportesScreen(),
    ),
    GoRoute(
      path: 'contratacion',
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => const ContratacionScreen(),
    ),
  ],
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
