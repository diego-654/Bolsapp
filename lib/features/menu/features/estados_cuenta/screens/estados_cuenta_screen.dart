import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/estado_cuenta/providers/estado_cuenta_provider.dart';
import 'package:sab_bolsapp/features/menu/features/estados_cuenta/views/mobile/estados_cuenta_view.dart';
import 'package:sab_bolsapp/features/menu/features/estados_cuenta/views/web/estados_cuenta_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class EstadosCuentaScreen extends ConsumerStatefulWidget {
  const EstadosCuentaScreen({super.key});

  @override
  EstadosCuentaScreenState createState() => EstadosCuentaScreenState();
}

class EstadosCuentaScreenState extends ConsumerState<EstadosCuentaScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(estadoCuentaProvider.notifier).initData();
      ref.read(estadoCuentaProvider.notifier).getDetalleUser();
      ref.read(estadoCuentaProvider.notifier).listarMeses();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const EstadosCuentaMobileView(),
      webView: const EstadosCuentaWebView(),
      context: context,
    );
  }
}
