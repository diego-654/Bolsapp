import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_celular/screens/cambiar_celular_screen.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_celular/screens/codigo_celular_screen.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_celular/screens/contra_celular_screen.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_celular/screens/destino_celular_screen.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_celular/screens/exito_celular_screen.dart';

final cambiarCelularRouter = GoRoute(
  path: 'cambiar-celular',
  routes: [
    GoRoute(
      path: 'form',
      builder: (context, state) => const CambiarCelularScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'contra',
      builder: (context, state) => const ContraCelularScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'destino',
      builder: (context, state) => const DestinoCelularScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'codigo',
      builder: (context, state) => const CodigoCelularScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'exito',
      builder: (context, state) => const ExitoCelularScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
  ],
  redirect: (context, state) {
    return null;
  },
);
