import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/provider/poliza_provider.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/widgets/web/card_orden_renta_fija.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/widgets/web/filtro_orden_renta_fija.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_tipo_operacion.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_tipo_orden.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/provider/orden_renta_fija_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_fecha_registro.dart';

class OrdenRentaFijaWebView extends ConsumerStatefulWidget {
  const OrdenRentaFijaWebView({super.key});

  @override
  OrdenRentaFijaWebViewState createState() => OrdenRentaFijaWebViewState();
}

class OrdenRentaFijaWebViewState extends ConsumerState<OrdenRentaFijaWebView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final ordenRFstate = ref.watch(ordenRentaFijaProvider);
    final polizasState = ref.watch(polizasProvider);

    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 70,
            child: Center(
              child: Text(
                'Consulta de orden Renta fija',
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
          const FiltroOrdenRentaFijaWeb(),
          if (ordenRFstate.filtro == EnumFiltroOrdenRentaFija.tipoOperacion)
            FiltroTipoOperacionWeb(
              tipoOperacion: ordenRFstate.tipoOperacion,
              changeTipoOperacion: (tipoOperacion) {
                ref.read(ordenRentaFijaProvider.notifier).changeTipoOperacion(
                      tipoOperacion,
                    );
              },
            ),
          if (ordenRFstate.filtro == EnumFiltroOrdenRentaFija.fechaRegistro)
            FiltroFechaRegistroWeb(
              fechaDesde: ordenRFstate.fechaRegistroDesde,
              fechaHasta: ordenRFstate.fechaRegistroHasta,
              diasFeriados: polizasState.diasFeriados,
              buscar: (fechaDesde, fechaHasta) {
                ref
                    .read(ordenRentaFijaProvider.notifier)
                    .changeFiltroFecha(fechaDesde, fechaHasta);
              },
            ),
          if (ordenRFstate.filtro == EnumFiltroOrdenRentaFija.tipoInstrumento)
            FiltroTipoOrdenWeb(
              tipoOrden: ordenRFstate.tipoOrden,
              changeTipoOrden: (tipoOrden) {
                ref
                    .read(ordenRentaFijaProvider.notifier)
                    .changeTipoOrden(tipoOrden);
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
                ...ordenRFstate.encabezados.map((e) {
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
                    return CardOrdenRentaFijaWeb(
                      ordenRentaFija: ordenRFstate.ordenesRentaFija[index],
                    );
                  },
                  itemCount: ordenRFstate.ordenesRentaFija.length,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
