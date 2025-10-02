import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/providers/renta_fija_provider.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/views/mobile/renta_fija_view.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/views/web/renta_fija_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class RentaFijaScreen extends ConsumerStatefulWidget {
  const RentaFijaScreen({super.key});

  @override
  RentaFijaScreenState createState() => RentaFijaScreenState();
}

class RentaFijaScreenState extends ConsumerState<RentaFijaScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(rentaFijaProvider.notifier).initData();
      ref.read(rentaFijaProvider.notifier).getRentaFija();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const RentaFijaMobileView(),
      webView: const RentaFijaWebView(),
      context: context,
    );
  }
}
