import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/views/mobile/ingreso_orden_view.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/views/web/ingreso_orden_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class IngresoOrdenScreen extends ConsumerStatefulWidget {
  const IngresoOrdenScreen({super.key});

  @override
  IngresoOrdenScreenState createState() => IngresoOrdenScreenState();
}

class IngresoOrdenScreenState extends ConsumerState<IngresoOrdenScreen> {
  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const IngresoOrdenMobileView(),
      webView: const IngresoOrdenWebView(),
      context: context,
    );
  }
}
