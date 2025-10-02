import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/router/cambipoint_cambiar_router.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/router/cambipoint_ctas_bancarias_router.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/router/cambipoint_favoritos_router.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/router/cambipoint_operaciones_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/routes/acciones_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/routes/acreedor_router.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/router/bolsapp_fav_router.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/router/bolsapp_inicio_router.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_menu/router/bolsapp_menu_router.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/router/bolsapp_neg_router.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_portafolio/router/bolsapp_port_router.dart';
import 'package:sab_bolsapp/features/dashboard/routes/dashboard_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/routes/deudor_router.dart';
import 'package:sab_bolsapp/features/menu/features/estados_cuenta/routes/estados_cuenta_router.dart';
import 'package:sab_bolsapp/features/estado_cuenta/routes/estado_cuenta_router.dart';
import 'package:sab_bolsapp/features/external/login/routes/login_router.dart';
import 'package:sab_bolsapp/features/external/recuperar-contra/routes/recuperar_contra_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/routes/fondos_router.dart';
import 'package:sab_bolsapp/features/home/routes/home_router.dart';
import 'package:sab_bolsapp/features/menu/router/menu_router.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/routes/ord_no_inme_router.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/router/perfil_router.dart';
import 'package:sab_bolsapp/features/mis_cuentas/routes/mis_cuentas_router.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/router/polizas_router.dart';
import 'package:sab_bolsapp/features/portafolios/routes/portafolios_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/router/renta_fija_router.dart';
import 'package:sab_bolsapp/features/shared/layouts/mobile/layout_bolsapp.dart';
import 'package:sab_bolsapp/features/shared/layouts/mobile/layout_cambipoint.dart';
import 'package:sab_bolsapp/features/shared/layouts/mobile/layout_home.dart';
import 'package:sab_bolsapp/features/shared/layouts/mobile/layout_dashboard.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/router/situacion_ordenes_router.dart';
import 'package:sab_bolsapp/features/soporte/routes/soporte_router.dart';

final routerMobile = GoRouter(
  navigatorKey: rootNavigatorKey,
  errorBuilder: (context, state) {
    //** rutas 404 */
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      AppRouter.go('/');
    });
    return const SizedBox.shrink();
  },
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      redirect: (context, state) async {
        return '/login';
      },
    ),
    loginRouter,
    perfilRouter,
    portafolioRouter,
    recuperarContraRouter,
    fondosRouter,
    estadoCuentaRouter,
    accionesRouter,
    acreedorRouter,
    rentaFijaRouter,
    deudorRouter,
    polizasRouter,
    ordenesNoInmeRouter,
    situacionOrdenesRouter,
    ordenRentaFijaRouter,
    ordenRentaVariableRouter,
    estadosCuentaRouter,
    bolsappTermCondRouter,
    bolsappEsperaRouter,
    bolsappMenuRouter,
    bolsappOrdenesVigentes,
    bolsappCompraVentaLocal,
    bolsappCompraVentaInternational,
    bolsappHistoricoOrdenes,
    cuentaSolesRouter,
    cuentaDolaresRouter,
    cambipointEsperaRouter,
    cambipointSelectorOrigenRouter,
    cambipointSelectorDestinoRouter,
    cambipointOperacionDetalleRouter,
    cambipointRepetirOperacionRouter,
    cambipointEditarSelectorOrigenRouter,
    cambipointEditarSelectorDestinoRouter,
    cambipointFiltroRouter,
    cambipointFiltroTipoRouter,
    cambipointFiltroEstadoRouter,
    cambipointFiltroFechaRouter,
    cambipointNuevaCtaBancariaRouter,
    cambipointNuevoBancoRouter,
    cambipointNuevoTipoCuentaRouter,
    cambipointNuevoTipoMonedaRouter,
    cambipointCtaBancariaFiltroRouter,
    cambipointCtaBancariaFiltroBancoRouter,
    cambipointCtaBancariaFiltroTipoRouter,
    cambipointCtaBancariaFiltroEstadoRouter,
    cambipointFavoritoFiltroRouter,
    cambipointFavoritoFiltroTipoRouter,
    cambipointFavoritoFiltroBancoRouter,
    StatefulShellRoute.indexedStack(
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state, navigationShell) {
        return LayoutHome(
          navigationShell: navigationShell,
        );
      },
      branches: [
        StatefulShellBranch(
          routes: [
            homeRouter,
          ],
        ),
        StatefulShellBranch(
          routes: [
            misCuentasHomeRouter,
          ],
        ),
        if (!kIsWeb)
          StatefulShellBranch(
            routes: [
              soporteRouter,
            ],
          ),
        StatefulShellBranch(
          routes: [
            menuRouter,
          ],
        ),
      ],
    ),
    ShellRoute(
      builder: (context, state, child) {
        return LayoutDashboardMobile(child: child);
      },
      navigatorKey: dashboardShellNavigatorKey,
      routes: [
        dashboardRouter,
        misCuentasDashboardRouter,
        portafolioDashboardRouter,
        menuDashboardRouter
      ],
    ),
    ShellRoute(
      builder: (context, state, child) {
        return LayoutBolsappMobile(child: child);
      },
      navigatorKey: bolsappShellNavigatorKey,
      routes: [
        bolsappHomeRouter,
        bolsappNegociacionRouter,
        bolsappPortafolioRouter,
        bolsappFavoritosRouter
      ],
    ),
    ShellRoute(
      builder: (context, state, child) {
        return LayoutCambipointMobile(child: child);
      },
      navigatorKey: cambipointShellNavigatorKey,
      routes: [
        cambipointCambiarRouter,
        cambipointCotizacion,
        cambipointOperacionesRouter,
        cambipointCtasBancariasRouter,
        cambipointFavoritosRouter,
      ],
    ),
  ],
);
