import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/menu/features/estados_cuenta/screens/estados_cuenta_screen.dart';

final estadosCuentaRouter = GoRoute(
  parentNavigatorKey: rootNavigatorKey,
  path: '/estados-cuenta',
  builder: (context, state) => const EstadosCuentaScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final estadosCuentaRouterWeb = GoRoute(
  path: '/estados-cuenta',
  builder: (context, state) => const EstadosCuentaScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
