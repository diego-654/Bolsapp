import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/screens/renta_fija_screen.dart';

final rentaFijaRouter = GoRoute(
  path: '/renta-fija',
  builder: (context, state) => const RentaFijaScreen(),
  parentNavigatorKey: rootNavigatorKey,
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final rentaFijaRouterWeb = GoRoute(
  path: '/renta-fija',
  builder: (context, state) => const RentaFijaScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
