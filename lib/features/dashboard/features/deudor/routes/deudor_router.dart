import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/screens/deudor_screen.dart';

final deudorRouter = GoRoute(
  path: '/deudor',
  builder: (context, state) => const DeudorScreen(),
  parentNavigatorKey: rootNavigatorKey,
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final deudorRouterWeb = GoRoute(
  path: '/deudor',
  builder: (context, state) => const DeudorScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
