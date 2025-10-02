import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_portafolio/screens/bolsapp_port_screen.dart';

final bolsappPortafolioRouter = GoRoute(
  path: '/bolsapp-portafolio',
  parentNavigatorKey: bolsappShellNavigatorKey,
  builder: (context, state) => const BolsappPortScreen(),
  redirect: (context, state) {
    return internalGuard(withPortafolio: true, context: context);
  },
);
