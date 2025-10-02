import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/providers/cambipoint_ctas_bancarias_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/widgets/tipo_cuenta_item.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointNuevoTipoCuentaScreen extends ConsumerStatefulWidget {
  const CambipointNuevoTipoCuentaScreen({super.key});

  @override
  CambipointNuevoTipoCuentaScreenState createState() =>
      CambipointNuevoTipoCuentaScreenState();
}

class CambipointNuevoTipoCuentaScreenState
    extends ConsumerState<CambipointNuevoTipoCuentaScreen> {
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final cambipointCtaBancariaState = ref.watch(cambipointCtasBancariasProvider);
    return Scaffold(
      appBar: CustomCambipointAppBar(
        onBack: () {
          context.pop();
        },
        text: 'Tipo de moneda',
      ),
      body: Container(
        color: isDarkMode ? AppColors.greenBackground : Colors.white,
        child: CustomScrollView(
          slivers: [
            for (var tipoCuenta in cambipointCtaBancariaState.tiposCuenta)
              SliverPadding(
                padding: const EdgeInsets.only(top: 32, left: 32, right: 32),
                sliver: SliverToBoxAdapter(
                  child: TipoCuentaItem(
                    tipoCuenta: tipoCuenta,
                    isSelected:
                        cambipointCtaBancariaState.tipoCuentaSeleccionado?.id ==
                            tipoCuenta.id,
                    onTap: () async {
                      ref
                          .read(cambipointCtasBancariasProvider.notifier)
                          .selectTipoCuenta(tipoCuenta);
                      routerMobile.go('/cambipoint-nueva-cta-bancaria');
                    },
                    isDarkMode: isDarkMode,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
