import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/features/soporte/screens/soporte_screen.dart';

final soporteRouter = GoRoute(
  path: '/soporte',
  builder: (context, state) => const SoporteScreen(),
);
