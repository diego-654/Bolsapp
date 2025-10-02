import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/screens/bolsapp_fav_screen.dart';

final bolsappFavoritosRouter = GoRoute(
  path: '/bolsapp-favoritos',
  parentNavigatorKey: bolsappShellNavigatorKey,
  builder: (context, state) => const BolsappFavScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
