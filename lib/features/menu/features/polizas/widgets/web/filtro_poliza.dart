import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/provider/poliza_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_horizontal.dart';

class FiltroPolizaWeb extends ConsumerWidget {
  const FiltroPolizaWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final polizasState = ref.watch(polizasProvider);
    return Container(
      height: 67,
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.primariosDarkPri4 : AppColors.neutros,
      ),
      padding: const EdgeInsets.only(
        left: 32,
        right: 32,
      ),
      child: Row(
        children: [
          Text(
            'Buscar Póliza por:',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: isDarkMode ? Colors.white : AppColors.primario300,
              height: 18 / 15,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
          const SizedBox(
            width: 15,
          ),
          SizedBox(
            height: 35,
            child: ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final filtroPoliza = polizasState.filtrosPoliza[index];
                return FiltroHorizontal(
                  seleccionado: polizasState.filtroPoliza ==
                      filtroPoliza.enumFiltroPoliza,
                  label: filtroPoliza.nombreFiltroPoliza,
                  onPress: () {
                    ref.read(polizasProvider.notifier).changeFiltroPoliza(
                          filtroPoliza.enumFiltroPoliza,
                        );
                  },
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(
                  width: 8,
                );
              },
              itemCount: polizasState.filtrosPoliza.length,
            ),
          ),
          const Spacer(),
          // OrdenarPor<EnumEncabezadoPoliza>(
          //   encabezado: polizasState.filtroEncabezado,
          //   encabezados: polizasState.encabezados,
          //   changeEncabezado: (encabezado) {
          //     ref
          //         .read(polizasProvider.notifier)
          //         .changeFiltroEncabezado(encabezado);
          //   },
          // ),
        ],
      ),
    );
  }
}
