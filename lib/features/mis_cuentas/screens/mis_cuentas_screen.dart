import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/dashboard/providers/dashboard_provider.dart';
import 'package:sab_bolsapp/features/mis_cuentas/views/mobile/mis_cuentas_view.dart';
import 'package:sab_bolsapp/features/mis_cuentas/views/web/mis_cuentas_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

enum MisCuentasRouteType { home, dashboard }

class MisCuentasScreen extends ConsumerStatefulWidget {
  const MisCuentasScreen({
    super.key,
    required this.routeType,
  });
  final MisCuentasRouteType routeType;

  @override
  MisCuentasScreenState createState() => MisCuentasScreenState();
}

class MisCuentasScreenState extends ConsumerState<MisCuentasScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(dashboardProvider.notifier).initData();
      ref.read(dashboardProvider.notifier).getDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView:  MisCuentasMobileView(routeType: widget.routeType),
      webView: const MisCuentasWebView(),
      context: context,
    );
  }
}
