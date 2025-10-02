import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_contra/screens/cambiar_contra_screen.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_contra/screens/codigo_contra_screen.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_contra/screens/destino_contra_screen.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_contra/screens/exito_contra_screen.dart';

final cambiarContraRouter = GoRoute(
  path: 'cambiar-contra',
  routes: [
    GoRoute(
      path: 'form',
      builder: (context, state) => const CambiarContraScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'destino',
      builder: (context, state) => const DestinoContraScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'codigo',
      builder: (context, state) => const CodigoContraScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'exito',
      builder: (context, state) => const ExitoContraScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
  ],
  redirect: (context, state) {
    return null;
  },
);
