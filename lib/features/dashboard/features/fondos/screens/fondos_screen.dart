import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/views/mobile/fondos_view.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/views/web/fondos_view.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/providers/fondos_provider.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class FondosScreen extends ConsumerStatefulWidget {
  const FondosScreen({super.key});

  @override
  FondosScreenState createState() => FondosScreenState();
}

class FondosScreenState extends ConsumerState<FondosScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(fondosProvider.notifier).initData();
      ref.read(fondosProvider.notifier).getFondos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const FondosMobileView(),
      webView: const FondosWebView(),
      context: context,
    );
  }
}
