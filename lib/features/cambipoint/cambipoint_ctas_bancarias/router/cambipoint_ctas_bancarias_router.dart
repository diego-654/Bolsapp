import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/screens/cambipoint_ctas_bancarias_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/screens/cambipoint_nueva_cta_bancaria_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/screens/filtros_screens/cambipoint_filtro_banco_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/screens/filtros_screens/cambipoint_filtro_estado_screeen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/screens/filtros_screens/cambipoint_filtro_tipo_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/screens/nuevo-cta-bancaria-screens/cambipoint_nuevo_banco_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/screens/nuevo-cta-bancaria-screens/cambipoint_nuevo_tipo_cuenta_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/screens/nuevo-cta-bancaria-screens/cambipoint_nuevo_tipo_moneda_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/screens/cambipoint_filtro_screen.dart';

final cambipointCtasBancariasRouter = GoRoute(
  path: '/cambipoint-ctas-bancarias',
  parentNavigatorKey: cambipointShellNavigatorKey,
  builder: (context, state) => const CambipointCtasBancariasScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointNuevaCtaBancariaRouter = GoRoute(
  path: '/cambipoint-nueva-cta-bancaria',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointNuevaCtaBancariaScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointNuevoBancoRouter = GoRoute(
  path: '/cambipoint-nuevo-banco',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointNuevoBancoScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointNuevoTipoCuentaRouter = GoRoute(
  path: '/cambipoint-nuevo-tipo-cuenta',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointNuevoTipoCuentaScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointNuevoTipoMonedaRouter = GoRoute(
  path: '/cambipoint-nuevo-tipo-moneda',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointNuevoTipoMonedaScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointCtaBancariaFiltroRouter = GoRoute(
  path: '/cambipoint-filtro-ctas-bancarias',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointFiltroScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointCtaBancariaFiltroBancoRouter = GoRoute(
  path: '/cambipoint-ctas-bancarias-filtro-banco',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointFiltroBancoScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointCtaBancariaFiltroTipoRouter = GoRoute(
  path: '/cambipoint-ctas-bancarias-filtro-tipo',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointFiltroTipoScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointCtaBancariaFiltroEstadoRouter = GoRoute(
  path: '/cambipoint-ctas-bancarias-filtro-estado',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointFiltroEstadoScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);