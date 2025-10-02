import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/views/mobile/orden_renta_variable_view.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/views/web/orden_renta_variable_view.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/provider/orden_renta_variable_provider.dart';

class OrdenRentaVariableScreen extends ConsumerStatefulWidget {
  const OrdenRentaVariableScreen({super.key});

  @override
  OrdenRentaVariableScreenState createState() =>
      OrdenRentaVariableScreenState();
}

class OrdenRentaVariableScreenState
    extends ConsumerState<OrdenRentaVariableScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref
          .read(ordenRentaVariableProvider.notifier)
          .changeFiltro(EnumFiltroOrdenRentaVariable.todos);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: const OrdenRentaVariableMobileView(),
      webView: const OrdenRentaVariableWebView(),
      context: context,
    );
  }
}
