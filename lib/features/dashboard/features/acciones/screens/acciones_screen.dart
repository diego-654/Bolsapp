import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/providers/acciones_provider.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/views/mobile/acciones_view.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/views/web/acciones_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class AccionesScreen extends ConsumerStatefulWidget {
  const AccionesScreen({super.key});

  @override
  AccionesScreenState createState() => AccionesScreenState();
}

class AccionesScreenState extends ConsumerState<AccionesScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(accionesProvider.notifier).initData();
      ref.read(accionesProvider.notifier).getAcciones();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const AccionesMobileView(),
      webView: const AccionesWebView(),
      context: context,
    );
  }
}
