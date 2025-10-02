import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/provider/orden_renta_variable_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_horizontal.dart';
import 'package:sab_bolsapp/features/shared/widgets/ordenar_por.dart';

class FiltroOrdenRentaVariableWeb extends ConsumerWidget {
  const FiltroOrdenRentaVariableWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final ordenState = ref.watch(ordenRentaVariableProvider);
    return Container(
      height: 67,
      decoration: BoxDecoration(
        color: isDarkMode
            ? AppColors.primariosDarkPri4
            : AppColors.grisesLightgray07,
      ),
      padding: const EdgeInsets.only(
        left: 32,
        right: 32,
      ),
      child: Row(
        children: [
          Text(
            'Buscar orden por:',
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
                final filtro = ordenState.filtros[index];
                return FiltroHorizontal(
                  seleccionado:
                      ordenState.filtro == filtro.enumFiltroOrRentaVariable,
                  label: filtro.nombreFiltroOrRentaVariable,
                  onPress: () {
                    ref.read(ordenRentaVariableProvider.notifier).changeFiltro(
                          filtro.enumFiltroOrRentaVariable,
                        );
                  },
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(
                  width: 8,
                );
              },
              itemCount: ordenState.filtros.length,
            ),
          ),
          const Spacer(),
          // OrdenarPor<EnumEncabezadoOrdenRentaVariable>(
          //   encabezado: ordenState.filtroEncabezado,
          //   encabezados: ordenState.encabezados,
          //   changeEncabezado: (encabezado) {
          //     ref
          //         .read(ordenRentaVariableProvider.notifier)
          //         .changeFiltroEncabezado(encabezado);
          //   },
          // ),
        ],
      ),
    );
  }
}
