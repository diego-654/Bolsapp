import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/screens/bolsapp_espera.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/screens/bolsapp_home.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/screens/inicio_term_cond.dart';

final bolsappEsperaRouter = GoRoute(
  path: '/bolsapp-espera',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const BolsappEsperaScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final bolsappHomeRouter = GoRoute(
  path: '/bolsapp-home',
  parentNavigatorKey: bolsappShellNavigatorKey,
  builder: (context, state) => const BolsappHomeScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final bolsappTermCondRouter = GoRoute(
  path: '/bolsapp-term-cond',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) => const InicioTermCondScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

// Future<String?> internalGuardCorebit() async {
//   final isAuth = await BolsappInicioService().verifyAuthCorebit();
//   if (isAuth) {
//     return null;
//   }

//   return '/menu';
// }
