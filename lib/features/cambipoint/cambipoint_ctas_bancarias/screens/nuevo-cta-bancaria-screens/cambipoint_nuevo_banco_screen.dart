import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/providers/cambipoint_ctas_bancarias_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/widgets/banco_item.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointNuevoBancoScreen extends ConsumerStatefulWidget {
  const CambipointNuevoBancoScreen({super.key});

  @override
  CambipointNuevoBancoScreenState createState() =>
      CambipointNuevoBancoScreenState();
}

class CambipointNuevoBancoScreenState
    extends ConsumerState<CambipointNuevoBancoScreen> {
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
        text: 'Selecciona tu banco',
      ),
      body: Container(
        color: isDarkMode ? AppColors.greenBackground : Colors.white,
        child: CustomScrollView(
          slivers: [
            for (var banco in cambipointCtaBancariaState.bancos)
              SliverPadding(
                padding: const EdgeInsets.only(top: 32, left: 32, right: 32),
                sliver: SliverToBoxAdapter(
                  child: BancoItem(
                    banco: banco,
                    isSelected:
                        cambipointCtaBancariaState.bancoSeleccionado?.id ==
                            banco.id,
                    onTap: () async {
                      ref
                          .read(cambipointCtasBancariasProvider.notifier)
                          .selectBanco(banco);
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
