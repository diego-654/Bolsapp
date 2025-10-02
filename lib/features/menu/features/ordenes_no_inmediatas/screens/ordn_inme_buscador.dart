import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/providers/ordn_inme_provider.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/views/mobile/ordn_inme_bus_view.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/views/web/ordn_inme_bus_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class OrdNInmeBuscadorScreen extends ConsumerStatefulWidget {
  const OrdNInmeBuscadorScreen({super.key});

  @override
  OrdNInmeBuscadorScreenState createState() => OrdNInmeBuscadorScreenState();
}

class OrdNInmeBuscadorScreenState
    extends ConsumerState<OrdNInmeBuscadorScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      if (ref.read(ordnInmeProvider).tipoAccion == null) {
        context.go('/ord-no-inme/ingreso');
      } else {
        ref.read(ordnInmeProvider.notifier).initData();
        ref.read(ordnInmeProvider.notifier).obtenerNegociacionValores();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const OrdNInmeBusMobileView(),
      webView: const OrdNInmeBusWebView(),
      context: context,
    );
  }
}
