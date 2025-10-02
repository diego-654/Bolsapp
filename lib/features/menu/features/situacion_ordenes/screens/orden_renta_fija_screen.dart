import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/views/mobile/orden_renta_fija_view.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/views/web/orden_renta_fija_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/provider/orden_renta_fija_provider.dart';

class OrdenRentaFijaScreen extends ConsumerStatefulWidget {
  const OrdenRentaFijaScreen({super.key});

  @override
  OrdenRentaFijaScreenState createState() => OrdenRentaFijaScreenState();
}

class OrdenRentaFijaScreenState extends ConsumerState<OrdenRentaFijaScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref
          .read(ordenRentaFijaProvider.notifier)
          .changeFiltro(EnumFiltroOrdenRentaFija.todos);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const OrdenRentaFijaMobileView(),
      webView: const OrdenRentaFijaWebView(),
      context: context,
    );
  }
}
