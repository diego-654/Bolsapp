import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/external/login/screen/codigo_screen.dart';
import 'package:sab_bolsapp/features/external/login/screen/destino_codigo_screen.dart';
import 'package:sab_bolsapp/features/external/login/screen/login_screen.dart';

final loginRouter = GoRoute(
  path: '/login',
  builder: (context, state) => const LoginScreen(),
  parentNavigatorKey: rootNavigatorKey,
  routes: [
    GoRoute(
      path: 'destino',
      builder: (context, state) => const DestinoCodigoScreen(),
      redirect: (context, state) {
        return noWebGuard();
      },
    ),
    GoRoute(
      path: 'codigo',
      builder: (context, state) => const CondigoScreen(),
      redirect: (context, state) {
        return noWebGuard();
      },
    ),
  ],
  // redirect: (context, state) {
  //   return externalGuard();
  // },
);

final loginRouterWeb = GoRoute(
  path: '/login',
  builder: (context, state) => const LoginScreen(),
  redirect: (context, state) {
    return externalGuard();
  },
);
