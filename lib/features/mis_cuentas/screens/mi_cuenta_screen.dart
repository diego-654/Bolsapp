import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/mis_cuentas/provider/mis_cuentas_provider.dart';
import 'package:sab_bolsapp/features/mis_cuentas/views/mobile/mi_cuenta_view.dart';
import 'package:sab_bolsapp/features/mis_cuentas/views/web/mi_cuenta_view.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/services/platform_service.dart';

class MiCuentaScreen extends ConsumerStatefulWidget {
  const MiCuentaScreen({
    super.key,
    required this.tipoMoneda,
  });

  final TipoMoneda tipoMoneda;

  @override
  CuentaScreenState createState() => CuentaScreenState();
}

class CuentaScreenState extends ConsumerState<MiCuentaScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(cuentaProvider.notifier).initData();
      ref.read(cuentaProvider.notifier).getCuenta(
            tipoMoneda: widget.tipoMoneda == TipoMoneda.pen ? 'SOL' : 'USD',
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    return PlatformService.view(
      mobileView: MiCuentaMobileView(
        tipoMoneda: widget.tipoMoneda,
      ),
      webView: MiCuentaWebView(
        tipoMoneda: widget.tipoMoneda,
      ),
      context: context,
    );
  }
}
