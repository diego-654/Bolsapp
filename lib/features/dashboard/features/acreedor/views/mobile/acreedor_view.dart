import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/providers/acreedor_provider.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/widgets/mobile/acreedor_dialog.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/widgets/mobile/card_acreedor.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_moneda_2.dart';

class AcreedorMobileView extends ConsumerStatefulWidget {
  const AcreedorMobileView({super.key});

  @override
  AcreedorMobileViewState createState() => AcreedorMobileViewState();
}

class AcreedorMobileViewState extends ConsumerState<AcreedorMobileView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final acreedorState = ref.watch(acreedorProvider);

    return Scaffold(
      appBar: CustomMenuBar(
        onBack: () {
          AppRouter.pop('/dashboard');
        },
        text: 'Reporte acreedor',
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
                  ref.read(acreedorProvider.notifier).initData();
                  ref.read(acreedorProvider.notifier).getAcreedor();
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
                return Center(
                  child: CardAcreedor(
                    acreedor: acreedorState.acreedores[index],
                    onPress: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AcreedorDialog(
                            acreedor: acreedorState.acreedores[index],
                          );
                        },
                      );
                    },
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(
                  height: 16,
                );
              },
              itemCount: acreedorState.acreedores.length,
            ),
          )
        ],
      ),
    );
  }
}
