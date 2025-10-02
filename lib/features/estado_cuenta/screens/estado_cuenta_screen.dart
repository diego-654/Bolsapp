import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/estado_cuenta/providers/estado_cuenta_provider.dart';
import 'package:sab_bolsapp/features/estado_cuenta/views/mobile/estado_cuenta_view.dart';
import 'package:sab_bolsapp/features/estado_cuenta/views/web/estado_cuenta_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class EstadoCuentaScreen extends ConsumerStatefulWidget {
  const EstadoCuentaScreen({super.key});

  @override
  EstadoCuentaScreenState createState() => EstadoCuentaScreenState();
}

class EstadoCuentaScreenState extends ConsumerState<EstadoCuentaScreen> {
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
      mobileView: const EstadoCuentaMobileView(),
      webView: const EstadoCuentaWebView(),
      context: context,
    );
  }
}
