import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/widgets/web/card_orden_renta_variable.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/widgets/web/filtro_orden_renta_variable.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_situacion_orden.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_tipo_operacion.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/provider/orden_renta_variable_provider.dart';

class OrdenRentaVariableWebView extends ConsumerStatefulWidget {
  const OrdenRentaVariableWebView({super.key});

  @override
  OrdenRentaVariableWebViewState createState() =>
      OrdenRentaVariableWebViewState();
}

class OrdenRentaVariableWebViewState
    extends ConsumerState<OrdenRentaVariableWebView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final ordenRVstate = ref.watch(ordenRentaVariableProvider);

    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 70,
            child: Center(
              child: Text(
                'Consulta de orden Renta variable',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode ? AppColors.white : AppColors.primario300,
                  height: 21.6 / 18,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
          ),
          const FiltroOrdenRentaVariableWeb(),
          if (ordenRVstate.filtro == EnumFiltroOrdenRentaVariable.tipoOperacion)
            FiltroTipoOperacionWeb(
              tipoOperacion: ordenRVstate.tipoOperacion,
              changeTipoOperacion: (tipoOperacion) {
                ref
                    .read(ordenRentaVariableProvider.notifier)
                    .changeTipoOperacion(
                      tipoOperacion,
                    );
              },
            ),
          if (ordenRVstate.filtro ==
              EnumFiltroOrdenRentaVariable.situacionOrden)
            FiltroSituacionOrdenWeb(
              situacionOrden: ordenRVstate.situacionOrden,
              changeSituacionOrden: (situacionOrden) {
                ref
                    .read(ordenRentaVariableProvider.notifier)
                    .changeSituacionOrden(
                      situacionOrden,
                    );
              },
            ),
          Container(
            decoration: BoxDecoration(
              color: isDarkMode ? AppColors.appBarDark : AppColors.white,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 36,
            ),
            height: 54,
            child: Row(
              children: [
                ...ordenRVstate.encabezados.map((e) {
                  return Expanded(
                    flex: e.flex,
                    child: Center(
                      child: Text(
                        e.label,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isDarkMode
                              ? AppColors.bodyB2B2Book
                              : AppColors.secundariosSec09,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  );
                }).toList(),
                const SizedBox(
                  width: 200,
                ),
              ],
            ),
          ),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverList.builder(
                  itemBuilder: (context, index) {
                    return CardOrdenRentaVariableWeb(
                      ordenRentaVariable:
                          ordenRVstate.ordenesRentaVariable[index],
                    );
                  },
                  itemCount: ordenRVstate.ordenesRentaVariable.length,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
