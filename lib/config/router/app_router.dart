import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_web.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';

final GlobalKey<NavigatorState> homeShellNavigatorKey =
    GlobalKey<NavigatorState>();

final GlobalKey<NavigatorState> dashboardShellNavigatorKey =
    GlobalKey<NavigatorState>();

final GlobalKey<NavigatorState> bolsappShellNavigatorKey =
    GlobalKey<NavigatorState>();

final GlobalKey<NavigatorState> cambipointShellNavigatorKey =
    GlobalKey<NavigatorState>();

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

Future<String?> internalGuard({
  bool withPortafolio = false,
  required BuildContext context,
}) async {
  final isAuth = await AuthService().verifyAuth();
  if (isAuth) {
    if (withPortafolio) {
      final Portafolio? portafolio = await PortafoliosService().getPortafolio();
      if (portafolio == null) {
        return '/portafolios';
      }
    }

    return null;
  }

  const snackBar = SnackBar(
    content: Text('Por favor, inicia sesión nuevamente.'),
  );

  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
  return '/';
}

Future<String?> externalGuard() async {
  final isAuth = await AuthService().verifyAuth();
  if (isAuth) {
    return kIsWeb ? '/dashboard' : '/home';
  }
  return null;
}

Future<String?> noWebGuard() async {
  if (kIsWeb) {
    return '/';
  }
  return null;
}

enum RouterType { mobile, webDesktop, webMobile }

class AppRouter {
  static GoRouter getAppRouter(RouterType routerType) {
    return routerType == RouterType.mobile || routerType == RouterType.webMobile
        ? routerMobile
        : routerWeb;
  }

  static go(String location) {
    routerMobile.go(location);
    routerWeb.go(location);
  }

  static push(String location) {
    if (kIsWeb) {
      routerMobile.go(location);
      routerWeb.go(location);
    } else {
      routerMobile.push(location);
    }
  }

  static pop(String location) {
    if (kIsWeb) {
      routerMobile.go(location);
    } else {
      routerMobile.pop();
    }
    routerWeb.go(location);
  }
}
