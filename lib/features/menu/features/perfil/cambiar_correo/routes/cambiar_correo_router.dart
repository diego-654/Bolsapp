import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_correo/screens/cambiar_correo_screen.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_correo/screens/codigo_correo_screen.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_correo/screens/contra_correo_screen.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_correo/screens/destino_correo_screen.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_correo/screens/exito_correo_screen.dart';

final cambiarCorreoRouter = GoRoute(
  path: 'cambiar-correo',
  routes: [
    GoRoute(
      path: 'form',
      builder: (context, state) => const CambiarCorreoScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'contra',
      builder: (context, state) => const ContraCorreoScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'destino',
      builder: (context, state) => const DestinoCorreoScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'codigo',
      builder: (context, state) => const CodigoCorreoScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
    GoRoute(
      path: 'exito',
      builder: (context, state) => const ExitoCorreoScreen(),
      parentNavigatorKey: rootNavigatorKey,
    ),
  ],
  redirect: (context, state) {
    return null;
  },
);
