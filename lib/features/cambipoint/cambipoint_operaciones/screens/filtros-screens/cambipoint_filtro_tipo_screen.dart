import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/widgets/filtro_item.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointFiltroTipoScreen extends ConsumerStatefulWidget {
  const CambipointFiltroTipoScreen({super.key});

  @override
  CambipointFiltroTipoScreenState createState() =>
      CambipointFiltroTipoScreenState();
}

class CambipointFiltroTipoScreenState
    extends ConsumerState<CambipointFiltroTipoScreen> {
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final cambipointOperacionesState = ref.watch(cambipointOperacionesProvider);
    return Scaffold(
      appBar: CustomCambipointAppBar(
        onBack: () {
          context.pop();
        },
        text: 'Tipo de operación',
      ),
      body: Container(
        color: isDarkMode ? AppColors.greenBackground : Colors.white,
        child: CustomScrollView(
          slivers: [
            for (var filtro in cambipointOperacionesState.filtrosTipo)
              SliverPadding(
                padding: const EdgeInsets.only(top: 32, left: 32, right: 32),
                sliver: SliverToBoxAdapter(
                  child: FiltroTipoItem(
                    filtro: filtro,
                    isSelected:
                        cambipointOperacionesState.tipoFilterSeleccionado?.id ==
                            filtro.id,
                    onTap: () async {
                      ref
                          .read(cambipointOperacionesProvider.notifier)
                          .selectTipoFilter(filtro);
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
