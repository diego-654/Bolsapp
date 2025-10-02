import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/providers/deudor_provider.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/views/mobile/deudor_view.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/views/web/deudor_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class DeudorScreen extends ConsumerStatefulWidget {
  const DeudorScreen({super.key});

  @override
  DeudorScreenState createState() => DeudorScreenState();
}

class DeudorScreenState extends ConsumerState<DeudorScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(deudorProvider.notifier).initData();
      ref.read(deudorProvider.notifier).getReporteDeudas();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const DeudorViewMobile(),
      webView: const DeudorViewWeb(),
      context: context,
    );
  }
}
