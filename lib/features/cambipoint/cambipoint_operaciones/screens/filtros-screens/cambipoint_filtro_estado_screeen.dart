import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/widgets/filtro_item.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointFiltroEstadoScreen extends ConsumerStatefulWidget {
  const CambipointFiltroEstadoScreen({super.key});

  @override
  CambipointFiltroEstadoScreenState createState() =>
      CambipointFiltroEstadoScreenState();
}

class CambipointFiltroEstadoScreenState
    extends ConsumerState<CambipointFiltroEstadoScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final cambipointOperacionesState = ref.watch(cambipointOperacionesProvider);

    return Scaffold(
      appBar: CustomCambipointAppBar(
        onBack: () {
          context.pop();
        },
        text: 'Estado de operación',
      ),
      body: Container(
        color: isDarkMode ? AppColors.greenBackground : Colors.white,
        child: CustomScrollView(
          slivers: [
            for (var filtro in cambipointOperacionesState.filtrosEstado)
              SliverPadding(
                padding: const EdgeInsets.only(top: 32, left: 32, right: 32),
                sliver: SliverToBoxAdapter(
                  child: FiltroEstadoItem(
                    filtro: filtro,
                    colorDarkMode: filtro.colorDarkMode,
                    colorLightMode: filtro.colorLightMode,
                    isSelected: cambipointOperacionesState
                            .estadoFilterSeleccionado?.id ==
                        filtro.id,
                    onTap: () async {
                      ref
                          .read(cambipointOperacionesProvider.notifier)
                          .selectEstadoFilter(filtro);
                      await ref
                          .read(cambipointOperacionesProvider.notifier)
                          .getOperaciones();
                      routerMobile.go('/cambipoint-operaciones');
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
