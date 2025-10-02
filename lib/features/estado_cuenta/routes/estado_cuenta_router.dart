import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/estado_cuenta/screens/estado_cuenta_screen.dart';

final estadoCuentaRouter = GoRoute(
  parentNavigatorKey: rootNavigatorKey,
  path: '/estado-cuenta',
  builder: (context, state) => const EstadoCuentaScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final estadoCuentaRouterWeb = GoRoute(
  path: '/estado-cuenta',
  builder: (context, state) => const EstadoCuentaScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
