import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/routes/acciones_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/routes/acreedor_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/routes/deudor_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/routes/fondos_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/router/renta_fija_router.dart';
import 'package:sab_bolsapp/features/dashboard/routes/dashboard_router.dart';
import 'package:sab_bolsapp/features/estado_cuenta/routes/estado_cuenta_router.dart';
import 'package:sab_bolsapp/features/external/login/routes/login_router.dart';
import 'package:sab_bolsapp/features/external/recuperar-contra/routes/recuperar_contra_router.dart';
import 'package:sab_bolsapp/features/home/routes/home_router.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/routes/ord_no_inme_router.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/router/polizas_router.dart';
import 'package:sab_bolsapp/features/menu/features/estados_cuenta/routes/estados_cuenta_router.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/router/situacion_ordenes_router.dart';
import 'package:sab_bolsapp/features/menu/router/menu_router.dart';
import 'package:sab_bolsapp/features/mis_cuentas/routes/mis_cuentas_router.dart';
import 'package:sab_bolsapp/features/portafolios/routes/portafolios_router.dart';
import 'package:sab_bolsapp/features/shared/layouts/web/inicio_layout.dart';
import 'package:sab_bolsapp/features/shared/layouts/web/internal_layout/internal_layout.dart';
import 'package:sab_bolsapp/features/shared/layouts/web/situacion_ordenes_layout.dart';
import 'package:sab_bolsapp/features/shared/layouts/web/ord_no_inmdiatas_layout.dart';

final routerWeb = GoRouter(
  initialLocation: '/',
  navigatorKey: rootNavigatorKey,
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      redirect: (context, state) async {
        return '/login';
      },
    ),
    loginRouterWeb,
    recuperarContraRouterWeb,
    portafolioRouter,
    portafolioDashboardRouterWeb,
    menuDashboardRouterWeb,
    menuRouterWeb,
    homeRouterWeb,
    StatefulShellRoute.indexedStack(
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state, navigationShell) {
        return InternalLayout(
          navigationShell: navigationShell,
        );
      },
      branches: [
        StatefulShellBranch(
          routes: [
            ShellRoute(
              builder: (context, state, child) {
                return OrdNoInmdiatasLayoutWeb(child: child);
              },
              routes: [
                ordenesNoInmeRouterWeb,
              ],
            ),
            ShellRoute(
              builder: (context, state, child) {
                return InicioLayoutWeb(child: child);
              },
              routes: [
                dashboardRouterWeb,
                estadoCuentaRouterWeb,
                cuentaSolesRouterWeb,
                cuentaDolaresRouterWeb,
                cuentaSolesDashboardRouterWeb,
                cuentaDolaresDashboardRouterWeb,
                fondosRouterWeb,
                rentaFijaRouterWeb,
                accionesRouterWeb,
                deudorRouterWeb,
                acreedorRouterWeb,
                misCuentasRouterWeb,
                polizasRouterWeb,
                estadosCuentaRouterWeb,
              ],
            ),
            ShellRoute(
              builder: (context, state, child) {
                return SituacionOrdenesLayoutWeb(child: child);
              },
              routes: [
                ordenRentaFijaRouterWeb,
                ordenRentaVariableRouterWeb,
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);
