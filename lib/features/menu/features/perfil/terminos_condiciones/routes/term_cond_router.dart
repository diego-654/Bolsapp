import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/terminos_condiciones/screens/term_cond_screen.dart';

final termCondRouter = GoRoute(
  path: 'term-cond',
  builder: (context, state) => const TermCondScreen(),
  parentNavigatorKey: rootNavigatorKey,
);
