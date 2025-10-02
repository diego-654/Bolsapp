import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/screens/cambipoint_confirmacion_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/screens/cambipoint_cotizacion_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/screens/cambipoint_cuenta_destino_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/screens/cambipoint_cuenta_origen_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/screens/cambipoint_espera_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/screens/cambipoint_exito_operacion_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/screens/cambipoint_selector_destino_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/screens/cambipoint_selector_origen_screen.dart';

final cambipointEsperaRouter = GoRoute(
  path: '/cambipoint-espera',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointEsperaScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointCambiarRouter = GoRoute(
  path: '/cambipoint-cambiar',
  parentNavigatorKey: cambipointShellNavigatorKey,
  builder: (context, state) => const CambipointCotizacionScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointSelectorOrigenRouter = GoRoute(
  path: '/cambipoint-selector-origen',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointSelectorOrigenScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointSelectorDestinoRouter = GoRoute(
  path: '/cambipoint-selector-destino',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointSelectorDestinoScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointCotizacion = GoRoute(
  path: '/cambipoint-cotizacion',
  routes: [
    GoRoute(
      path: 'cuenta-origen',
      builder: (context, state) => const CambipointCuentaOrigenScreen(),
      parentNavigatorKey: cambipointShellNavigatorKey,
    ),
    GoRoute(
      path: 'cuenta-destino',
      builder: (context, state) => const CambipointCuentaDestinoScreen(),
      parentNavigatorKey: cambipointShellNavigatorKey,
    ),
    GoRoute(
      path: 'confirmar-operacion',
      builder: (context, state) => const CambipointConfirmacionScreen(),
      parentNavigatorKey: cambipointShellNavigatorKey,
    ),
    GoRoute(
      path: 'exito-operacion',
      builder: (context, state) => const CambipointExitoOperacionScreen(),
      parentNavigatorKey: cambipointShellNavigatorKey,
    ),
  ],
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
