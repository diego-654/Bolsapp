import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/screens/acreedor_screen.dart';

final acreedorRouter = GoRoute(
  path: '/acreedor',
  builder: (context, state) => const AcreedorScreen(),
  parentNavigatorKey: rootNavigatorKey,
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final acreedorRouterWeb = GoRoute(
  path: '/acreedor',
  builder: (context, state) => const AcreedorScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
