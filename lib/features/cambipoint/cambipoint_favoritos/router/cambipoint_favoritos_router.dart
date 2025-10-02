import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/screens/cambipoint_filtro_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/screens/camibpoint_favoritos_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/screens/filtros-screens/cambipoint_filtro_banco_screen.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/screens/filtros-screens/cambipoint_filtro_tipo_screen.dart';

final cambipointFavoritosRouter = GoRoute(
  path: '/cambipoint-favoritos',
  parentNavigatorKey: cambipointShellNavigatorKey,
  builder: (context, state) => const CambipointFavoritosScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointFavoritoFiltroRouter = GoRoute(
  path: '/cambipoint-filtro-favoritos',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointFiltroScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointFavoritoFiltroTipoRouter = GoRoute(
  path: '/cambipoint-favoritos-filtro-tipo',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointFiltroTipoScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final cambipointFavoritoFiltroBancoRouter = GoRoute(
  path: '/cambipoint-favoritos-filtro-banco',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const CambipointFiltroBancoScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);