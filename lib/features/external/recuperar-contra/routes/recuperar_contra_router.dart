import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/features/external/recuperar-contra/providers/recuperar_contra_provider.dart';
import 'package:sab_bolsapp/features/external/recuperar-contra/screen/codigo_recuperar_screen.dart';
import 'package:sab_bolsapp/features/external/recuperar-contra/screen/contra_act_screen.dart';
import 'package:sab_bolsapp/features/external/recuperar-contra/screen/nueva_contra_screen.dart';
import 'package:sab_bolsapp/features/external/recuperar-contra/screen/recuperar_contra_screen.dart';

final recuperarContraRouter = GoRoute(
  path: '/recuperar-contra',
  routes: [
    GoRoute(
      path: 'buscar',
      builder: (context, state) => const RecuperarContraScreen(),
    ),
    GoRoute(
      path: 'codigo',
      builder: (context, state) => const CondigoRecuperarScreen(),
    ),
    GoRoute(
      path: 'nueva-contra',
      builder: (context, state) => const NuevaContraScreen(),
    ),
    GoRoute(
      path: 'contra-act',
      builder: (context, state) => const ContraActScreen(),
    ),
  ],
  redirect: (context, state) {
    return null;
  },
);

final recuperarContraRouterWeb = GoRoute(
  path: '/recuperar-contra',
  routes: [
    GoRoute(
      path: 'buscar',
      builder: (context, state) => const RecuperarContraScreen(),
    ),
    GoRoute(
      path: 'codigo',
      builder: (context, state) => const CondigoRecuperarScreen(),
      redirect: (context, state) {
        final ref = ProviderScope.containerOf(context);
        final numeroDocumento =
            ref.read(recuperarContraProvider).numeroDocumento;

        if (numeroDocumento == '') {
          return '/recuperar-contra/buscar';
        }

        return null;
      },
    ),
    GoRoute(
      path: 'nueva-contra',
      builder: (context, state) => const NuevaContraScreen(),
      redirect: (context, state) {
        final ref = ProviderScope.containerOf(context);
        final codigoVerificado =
            ref.read(recuperarContraProvider).codigoVerificado;

        if (!codigoVerificado) {
          return '/recuperar-contra/buscar';
        }

        return null;
      },
    ),
    GoRoute(
      path: 'contra-act',
      builder: (context, state) => const ContraActScreen(),
    ),
  ],
  redirect: (context, state) {
    return null;
  },
);
