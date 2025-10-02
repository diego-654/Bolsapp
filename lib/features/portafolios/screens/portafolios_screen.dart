import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/portafolios/views/mobile/portafolios_view.dart';
import 'package:sab_bolsapp/features/portafolios/views/web/portafolios_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class PortafoliosScreen extends ConsumerStatefulWidget {
  const PortafoliosScreen({super.key});

  @override
  PortafolioScreenState createState() => PortafolioScreenState();
}

class PortafolioScreenState extends ConsumerState<PortafoliosScreen> {
  final bool bolsappHabilitado = true;
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(portafolioProvider.notifier).initData();
      ref.read(portafolioProvider.notifier).getPortafolios();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const PortafoliosMobileView(),
      webView: const PortafoliosWebView(),
      context: context,
    );
  }
}
