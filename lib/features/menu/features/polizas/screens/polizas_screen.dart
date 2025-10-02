import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/provider/poliza_provider.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/views/mobile/polizas_view.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/views/web/polizas_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class PolizasScreen extends ConsumerStatefulWidget {
  const PolizasScreen({super.key});

  @override
  PolizasScreenState createState() => PolizasScreenState();
}

class PolizasScreenState extends ConsumerState<PolizasScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(polizasProvider.notifier).initData();
      ref.read(polizasProvider.notifier).changeFiltroPoliza(
            EnumFiltroPoliza.todos,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const PolizasMobileView(),
      webView: const PolizasWebView(),
      context: context,
    );
  }
}
