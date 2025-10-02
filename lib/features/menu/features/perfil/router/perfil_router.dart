import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_celular/routes/cambiar_celular_router.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_contra/routes/cambiar_contra_router.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_correo/routes/cambiar_correo_router.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/datos_perfil/routes/datos_perfil_router.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/screens/perfil_screen.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/terminos_condiciones/routes/term_cond_router.dart';

final perfilRouter = GoRoute(
  path: '/perfil',
  parentNavigatorKey: rootNavigatorKey,
  builder: (context, state) {
    return const PerfilScreen();
  },
  routes: [
    datosPerfilRouter,
    termCondRouter,
    cambiarCelularRouter,
    cambiarCorreoRouter,
    cambiarContraRouter,
  ],
);
