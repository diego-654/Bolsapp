import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/home/screens/home_screen.dart';

final homeRouter = GoRoute(
  path: '/home',
  builder: (context, state) => const HomeScreen(),
  redirect: (context, state) async {
    return internalGuard(withPortafolio: true, context: context);
  },
);

final homeRouterWeb = GoRoute(
  path: '/home',
  redirect: (context, state) {
    return '/dashboard';
  },
);
