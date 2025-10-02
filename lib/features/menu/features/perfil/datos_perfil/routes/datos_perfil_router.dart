import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/datos_perfil/datos_perfil_screen.dart';

final datosPerfilRouter = GoRoute(
  path: 'datos',
  builder: (context, state) => const DatosPerfilScreen(),
  parentNavigatorKey: rootNavigatorKey,
);
