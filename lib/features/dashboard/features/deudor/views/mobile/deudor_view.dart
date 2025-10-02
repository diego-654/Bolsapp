import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/providers/deudor_provider.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/widgets/mobile/card_deudor.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/widgets/mobile/deudor_dialog.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_moneda_2.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class DeudorViewMobile extends ConsumerStatefulWidget {
  const DeudorViewMobile({super.key});

  @override
  DeudorViewMobileState createState() => DeudorViewMobileState();
}

class DeudorViewMobileState extends ConsumerState<DeudorViewMobile> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final deudorState = ref.watch(deudorProvider);

    return Scaffold(
      appBar: CustomMenuBar(
        onBack: () {
          AppRouter.pop('/dashboard');
        },
        text: 'Reporte deudor',
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 28,
                bottom: 4,
              ),
              child: SwitchMoneda2(
                onChange: () {
                  ref.read(deudorProvider.notifier).initData();
                  ref.read(deudorProvider.notifier).getReporteDeudas();
                },
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 16,
              vertical: 20,
            ),
            sliver: SliverList.separated(
              itemBuilder: (context, index) {
                return CardDeudor(
                  reporteDeuda: deudorState.reporteDeudas[index],
                  onPress: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return DeudorDialog(
                          reporteDeudor: deudorState.reporteDeudas[index],
                        );
                      },
                    );
                  },
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(
                  height: 16,
                );
              },
              itemCount: deudorState.reporteDeudas.length,
            ),
          )
        ],
      ),
    );
  }
}
