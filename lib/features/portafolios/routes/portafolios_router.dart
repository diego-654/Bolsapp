import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/portafolios/screens/portafolios_dashboard_screen.dart';
import 'package:sab_bolsapp/features/portafolios/screens/portafolios_screen.dart';

final portafolioRouter = GoRoute(
  path: '/portafolios',
  builder: (context, state) => const PortafoliosScreen(),
  redirect: (context, state) {
    return internalGuard(context: context);
  },
);

final portafolioDashboardRouter = GoRoute(
  path: '/portafolio-dashboard',
  builder: (context, state) => const PortafolioDashboardScreen(),
  redirect: (context, state) {
    return internalGuard(context: context);
  },
);

final portafolioDashboardRouterWeb = GoRoute(
  path: '/portafolio-dashboard',
  redirect: (context, state) {
    //esta ruta no existe en web desktop pero si en mobile
    return '/portafolios';
  },
);
