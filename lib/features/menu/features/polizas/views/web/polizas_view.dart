import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/provider/poliza_provider.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/widgets/web/card_poliza.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/widgets/web/filtro_numero_poliza.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/widgets/web/filtro_poliza.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_fecha_registro.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_tipo_mercado.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_tipo_operacion.dart';

class PolizasWebView extends ConsumerStatefulWidget {
  const PolizasWebView({super.key});

  @override
  PolizasWebViewState createState() => PolizasWebViewState();
}

class PolizasWebViewState extends ConsumerState<PolizasWebView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final polizasState = ref.watch(polizasProvider);

    return Scaffold(
      body: Container(
        color: isDarkMode ? AppColors.appBarDark : Colors.transparent,
        child: Column(
          children: [
            SizedBox(
              height: 70,
              child: Center(
                child: Text(
                  'Consulta de Pólizas al ${DateFormat('dd/MM/yyyy').format(DateTime.now())}',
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
            const FiltroPolizaWeb(),
            if (polizasState.filtroPoliza == EnumFiltroPoliza.numeroPoliza)
              const FiltroNumeroPolizaWeb(),
            if (polizasState.filtroPoliza == EnumFiltroPoliza.fechaRegistro)
              FiltroFechaRegistroWeb(
                fechaDesde: polizasState.fechaRegistroDesde,
                fechaHasta: polizasState.fechaRegistroHasta,
                diasFeriados: polizasState.diasFeriados,
                buscar: (fechaDesde, fechaHasta) {
                  ref
                      .read(polizasProvider.notifier)
                      .changeFiltroFecha(fechaDesde, fechaHasta);
                },
              ),
            if (polizasState.filtroPoliza == EnumFiltroPoliza.tipoOperacion)
              FiltroTipoOperacionWeb(
                tipoOperacion: polizasState.tipoOperacion,
                changeTipoOperacion: (tipoOperacion) {
                  ref
                      .read(polizasProvider.notifier)
                      .changeTipoOperacion(tipoOperacion);
                },
              ),
            if (polizasState.filtroPoliza == EnumFiltroPoliza.tipoMercado)
              FiltroTipoMercadoWeb(
                tipoMercado: polizasState.tipoMercado,
                changeTipoMercado: (tipoMercado) {
                  ref.read(polizasProvider.notifier).changeTipoMercado(
                        tipoMercado,
                      );
                },
              ),
            Container(
              decoration: BoxDecoration(
                color: isDarkMode ? AppColors.cardDark : AppColors.white,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 36,
              ),
              height: 54,
              child: Row(
                children: [
                  // const SizedBox(
                  //   width: 50,
                  // ),
                  ...polizasState.encabezados.map((e) {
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
                  Container(
                    alignment: Alignment.centerRight,
                    width: 170,
                    // child: Container(
                    //   width: 150,
                    //   height: 34,
                    //   decoration: BoxDecoration(
                    //     color: AppColors.ctaC300,
                    //     borderRadius: BorderRadius.circular(8),
                    //   ),
                    //   child: TextButton(
                    //     onPressed: () {},
                    //     style: TextButton.styleFrom(
                    //       padding: EdgeInsets.zero,
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(8),
                    //       ),
                    //     ),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       children: [
                    //         const Text(
                    //           'Descargar todo',
                    //           style: TextStyle(
                    //             fontSize: 12,
                    //             fontWeight: FontWeight.w500,
                    //             color: AppColors.white,
                    //             height: 12 / 12,
                    //             leadingDistribution: TextLeadingDistribution.even,
                    //           ),
                    //         ),
                    //         const SizedBox(
                    //           width: 8.5,
                    //         ),
                    //         SvgPicture.asset(
                    //           'assets/icons/download_01.svg',
                    //           width: 18,
                    //           height: 18,
                    //           colorFilter: const ColorFilter.mode(
                    //             AppColors.white,
                    //             BlendMode.srcIn,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverList.builder(
                    itemBuilder: (context, index) {
                      return CardPolizaWeb(
                        poliza: polizasState.polizas[index],
                      );
                    },
                    itemCount: polizasState.polizas.length,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
