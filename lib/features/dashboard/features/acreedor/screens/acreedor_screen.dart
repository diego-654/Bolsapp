import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/providers/acreedor_provider.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/views/mobile/acreedor_view.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/views/web/acreedor_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class AcreedorScreen extends ConsumerStatefulWidget {
  const AcreedorScreen({super.key});

  @override
  AcreedorScreenState createState() => AcreedorScreenState();
}

class AcreedorScreenState extends ConsumerState<AcreedorScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(acreedorProvider.notifier).initData();
      ref.read(acreedorProvider.notifier).getAcreedor();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const AcreedorMobileView(),
      webView: const AcreedorWebView(),
      context: context,
    );
  }
}
