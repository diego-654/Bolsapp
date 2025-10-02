import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/listado_valores_internacional_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_international_deetail_provider.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/card_heart_favorito.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/grafico_html_internacional.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/services/snackbar_service.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:visibility_detector/visibility_detector.dart';

class BolsappDetalleInternationalScreen extends ConsumerStatefulWidget {
  const BolsappDetalleInternationalScreen({super.key});

  @override
  BolsappDetalleInternationalScreenState createState() =>
      BolsappDetalleInternationalScreenState();
}

class BolsappDetalleInternationalScreenState
    extends ConsumerState<BolsappDetalleInternationalScreen> {
  String detalleOpcion = 'Tecnico';
  ValorInternacionalDetails? detalle;
  bool isLoading = true;
  Timer? _timer;

  changeDetalleOpcion(String opcion) {
    setState(() {
      detalleOpcion = opcion;
    });
  }

  String convertirTimestamp(int timestamp) {
    DateTime fecha =
        DateTime.fromMillisecondsSinceEpoch(timestamp * 1000, isUtc: true);
    return '${fecha.hour.toString().padLeft(2, '0')}:${fecha.minute.toString().padLeft(2, '0')}:${fecha.second.toString().padLeft(2, '0')}';
  }

  @override
  void initState() {
    super.initState();
    obtenerDetalle();
  }

  autoUpdate() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      obtenerDetalle();
    });
  }

  obtenerDetalle() async {
    final bolsappNegState = ref.read(bolsappNegProvider2);
    detalle = await ref
        .read(internationalDetailsCacheProvider.notifier)
        .getDetail(bolsappNegState.valorInternational?.symbol01 ?? '');
    ref
        .read(bolsappNegProvider2.notifier)
        .onChangeValorInternacionalDetail(detalle!);
    // print(
    // 'Nuevo valor: ${bolsappNegState.valorInternational?.symbol01} - detalle');
    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  stopTimer() {
    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappNegState = ref.watch(bolsappNegProvider2);

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Detalle de Valor',
        onBack: () {
          context.pop();
        },
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.appBarDark : Colors.white,
        ),
        padding: EdgeInsets.only(
          left: 30,
          right: 30,
          top: 20,
          bottom: 19 + MediaQuery.of(context).padding.bottom,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  if (!isLoading) {
                    ref
                        .read(bolsappNegProvider2.notifier)
                        .changeTipoAccion(TipoAccion.comprar);
                    ref
                        .read(bolsappNegProvider2.notifier)
                        .changeOrdenAccion(OrdenAccion.enviar);
                    final bool horarioDMA = await ref
                        .read(bolsappNegProvider2.notifier)
                        .horarioDMAInternacional();
                    if (horarioDMA) {
                      routerMobile.push(
                          '/bolsapp-compra-venta-internacional/ingreso-orden-internacional');
                    }
                  } else {
                    SnackbarService.showSnackbar(
                        context: context,
                        message:
                            'Cargando los datos, por favor espere unos segundos');
                  }
                },
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                      color: AppColors.estadoExito,
                      borderRadius: BorderRadius.circular(10)),
                  child: const Center(
                    child: Text(
                      'COMPRAR',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              width: 30,
            ),
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  if (!isLoading) {
                    ref
                        .read(bolsappNegProvider2.notifier)
                        .changeTipoAccion(TipoAccion.vender);
                    ref
                        .read(bolsappNegProvider2.notifier)
                        .changeOrdenAccion(OrdenAccion.enviar);
                    final bool horarioDMA = await ref
                        .read(bolsappNegProvider2.notifier)
                        .horarioDMALocal();
                    if (horarioDMA) {
                      routerMobile.push(
                          '/bolsapp-compra-venta-internacional/ingreso-orden-internacional');
                    }
                    _timer?.cancel();
                  } else {
                    SnackbarService.showSnackbar(
                        context: context,
                        message:
                            'Cargando los datos, por favor espere unos segundos');
                  }
                },
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.secundariosSec201,
                      )),
                  child: const Center(
                    child: Text(
                      'VENDER',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secundariosSec201,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: VisibilityDetector(
        key: Key('${bolsappNegState.valorInternational?.symbol01}-detalle'),
        onVisibilityChanged: (VisibilityInfo info) {
          if (info.visibleFraction > 0) {
            autoUpdate();
            // print("El widget es visible: ${info.visibleFraction * 100}%");
          } else {
            // print("El widget no es visible");
            stopTimer();
          }
        },
        child: Container(
          decoration: BoxDecoration(
            color: isDarkMode
                ? AppColors.primariosDarkPri4
                : AppColors.casiBlanco2,
            border: Border(
              top: BorderSide(
                color: isDarkMode ? Colors.transparent : AppColors.griseslight,
                width: 2.0,
              ),
            ),
          ),
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 16, vertical: 10),
                sliver: DecoratedSliver(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: isDarkMode ? AppColors.cardDark : Colors.white),
                  sliver: SliverToBoxAdapter(
                    child: Container(
                      padding: const EdgeInsets.only(
                          left: 16, right: 16, top: 16, bottom: 16),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 12),
                                child: Image.network(
                                  'https://www.grupocoril.com/uploads/sab/dma-sab/${bolsappNegState.valorInternational?.symbol01.toLowerCase()}.png',
                                  fit: BoxFit.cover,
                                  height: 50,
                                  width: 50,
                                  errorBuilder: (context, error, stackTrace) {
                                    // En caso de error 404 u otro tipo de fallo, cargamos la imagen por defecto
                                    return Image.network(
                                        'https://financialmodelingprep.com/image-stock/${bolsappNegState.valorInternational?.symbol01.toUpperCase()}.png',
                                        fit: BoxFit.cover,
                                        height: 50,
                                        width: 50, errorBuilder:
                                            (context, error, stackTrace) {
                                      return Image.network(
                                        'https://www.grupocoril.com/uploads/sab/dma-sab/icon-bolsapp-lite.png',
                                        fit: BoxFit.cover,
                                        height: 50,
                                        width: 50,
                                      );
                                    });
                                  },
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      bolsappNegState
                                              .valorInternational?.symbol01 ??
                                          '',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                        height: 19.2 / 16,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 4,
                                    ),
                                    Text(
                                      bolsappNegState
                                              .valorInternational?.name01 ??
                                          '',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                        height: 14.4 / 12,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  if (!isLoading) ...[
                                    if (detalle != null) ...[
                                      Text(
                                        '\$ ${detalle?.c == 0 ? '' : NumberFormatter.format(detalle?.c)}',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: isDarkMode
                                              ? Colors.white
                                              : AppColors.primario300,
                                          height: 19.2 / 16,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${detalle?.dp == 0 ? '' : NumberFormatter.format(detalle?.dp)}%',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color:
                                              (detalle?.dp?.isNegative ?? false)
                                                  ? AppColors.estadosError01
                                                  : AppColors.estadoExito,
                                          height: 12 / 12,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        convertirTimestamp(detalle!.t),
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: isDarkMode
                                              ? Colors.white
                                              : AppColors.primario300,
                                          height: 12 / 12,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                    ] else ...[
                                      const Text(
                                        'Error',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.estadosError01,
                                          height: 18 / 15,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                    ],
                                  ] else ...[
                                    const SizedBox(
                                      width: 10,
                                      height: 10,
                                      child: Center(
                                        child: CircularProgressIndicator(
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  AppColors.tabsBolsapp),
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          CardHeartFavorito(
                              valor: bolsappNegState
                                      .valorInternational?.symbol01 ??
                                  ''),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 16, vertical: 10),
                sliver: DecoratedSliver(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: isDarkMode ? AppColors.cardDark : Colors.white),
                  sliver: const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: GraficoInternacionalContainer(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class ProfundidadCard extends ConsumerWidget {
//   const ProfundidadCard({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context, ref) {
//     final isDarkMode = ref.read(switchProvider).isDarkMode;
//     final bolsappNegState = ref.watch(bolsappNegProvider2);

//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(
//           child: Column(
//             children: [
//               Container(
//                 decoration: const BoxDecoration(
//                     border: Border(
//                         bottom: BorderSide(color: AppColors.primarioLight))),
//                 child: Container(
//                   padding: const EdgeInsets.only(right: 23),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Mejor compra',
//                         style: TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.w400,
//                           color:
//                               isDarkMode ? Colors.white : AppColors.primario300,
//                           height: 14.4 / 12,
//                           leadingDistribution: TextLeadingDistribution.even,
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 7,
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             NumberFormatter.format(bolsappNegState
//                                 .mejorCompraItem?.cantidad
//                                 .toDouble()),
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w500,
//                               color: isDarkMode
//                                   ? Colors.white
//                                   : AppColors.primario300,
//                               height: 16.8 / 14,
//                               leadingDistribution: TextLeadingDistribution.even,
//                             ),
//                           ),
//                           // Row(
//                           //   children: [
//                               // Padding(
//                               //   padding: const EdgeInsets.only(right: 8),
//                               //   child: SvgPicture.asset(
//                               //       'assets/icons/trend-up-01.svg',
//                               //       height: 16,
//                               //       width: 16,
//                               //       colorFilter: ColorFilter.mode(
//                               //           isDarkMode
//                               //               ? AppColors.secundariosSec08
//                               //               : AppColors.primarioLight,
//                               //           BlendMode.srcIn)),
//                               // ),
//                               // Text(
//                               //   '${bolsappNegState.indicadorValorInternational?.moneda ?? ''} ${bolsappNegState.mejorCompraItem?.precio ?? ''}',
//                               //   style: const TextStyle(
//                               //     fontSize: 14,
//                               //     fontWeight: FontWeight.w500,
//                               //     color: AppColors.estadoExito,
//                               //     height: 14.4 / 12,
//                               //     leadingDistribution:
//                               //         TextLeadingDistribution.even,
//                               //   ),
//                               // ),
//                           //   ],
//                           // ),
//                         ],
//                       ),
//                       const SizedBox(
//                         height: 13,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.only(right: 23, top: 12.5),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Text(
//                           'Cantidad',
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w500,
//                             color: AppColors.ctaC300,
//                             height: 14.4 / 12,
//                             leadingDistribution: TextLeadingDistribution.even,
//                           ),
//                         ),
//                         const SizedBox(
//                           height: 24.5,
//                         ),
//                         if (bolsappNegState.lineasProfundidad?.compra != null)
//                           ...bolsappNegState.lineasProfundidad!.compra
//                               .map((elemento) => Column(
//                                     children: [
//                                       Text(
//                                         NumberFormatter.format(
//                                             elemento.cantidad.toDouble()),
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w400,
//                                           color: isDarkMode
//                                               ? AppColors.textNoSeleccionado
//                                               : AppColors.primario300,
//                                           height: 14.4 / 12,
//                                           leadingDistribution:
//                                               TextLeadingDistribution.even,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 20),
//                                     ],
//                                   ))
//                               .toList(),
//                       ],
//                     ),
//                     const Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Text(
//                           'Compra',
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w500,
//                             color: AppColors.ctaC300,
//                             height: 14.4 / 12,
//                             leadingDistribution: TextLeadingDistribution.even,
//                           ),
//                         ),
//                         SizedBox(
//                           height: 24.5,
//                         ),
//                         // if (bolsappNegState.lineasProfundidad?.compra != null)
//                         //   ...bolsappNegState.lineasProfundidad!.compra
//                         //       .map((elemento) => Column(
//                         //             children: [
//                         //               Text(
//                         //                 '${bolsappNegState.indicadorValorInternational?.moneda} ${elemento.precio.toString()}',
//                         //                 style: TextStyle(
//                         //                   fontSize: 12,
//                         //                   fontWeight: FontWeight.w500,
//                         //                   color: isDarkMode
//                         //                       ? Colors.white
//                         //                       : AppColors.primario300,
//                         //                   height: 14.4 / 12,
//                         //                   leadingDistribution:
//                         //                       TextLeadingDistribution.even,
//                         //                 ),
//                         //               ),
//                         //               const SizedBox(height: 20),
//                         //             ],
//                         //           ))
//                         //       .toList(),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         Container(
//           height: 200,
//           width: 1,
//           color: AppColors.primarioLight,
//         ),
//         Expanded(
//           child: Column(
//             children: [
//               Container(
//                 decoration: const BoxDecoration(
//                     border: Border(
//                         bottom: BorderSide(color: AppColors.primarioLight))),
//                 child: Container(
//                   padding: const EdgeInsets.only(left: 18),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       Text(
//                         'Mejor venta',
//                         style: TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.w400,
//                           color:
//                               isDarkMode ? Colors.white : AppColors.primario300,
//                           height: 14.4 / 12,
//                           leadingDistribution: TextLeadingDistribution.even,
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 7,
//                       ),
//                       // Row(
//                       //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       //   children: [
//                           // Row(
//                           //   children: [
//                               // Padding(
//                               //   padding: const EdgeInsets.only(right: 8),
//                               //   child: SvgPicture.asset(
//                               //       'assets/icons/trend-up-01.svg',
//                               //       height: 16,
//                               //       width: 16,
//                               //       colorFilter: ColorFilter.mode(
//                               //           isDarkMode
//                               //               ? AppColors.secundariosSec08
//                               //               : AppColors.primarioLight,
//                               //           BlendMode.srcIn)),
//                               // ),
//                               // Text(
//                               //   '${bolsappNegState.indicadorValorInternational?.moneda ?? ''} ${bolsappNegState.mejorVentaItem?.precio ?? ''}',
//                               //   style: const TextStyle(
//                               //     fontSize: 14,
//                               //     fontWeight: FontWeight.w500,
//                               //     color: AppColors.estadosError01,
//                               //     height: 14.4 / 12,
//                               //     leadingDistribution:
//                               //         TextLeadingDistribution.even,
//                               //   ),
//                               // ),
//                           //   ],
//                           // ),
//                       //     Text(
//                       //       NumberFormatter.format(bolsappNegState
//                       //           .mejorVentaItem?.cantidad
//                       //           .toDouble()),
//                       //       style: TextStyle(
//                       //         fontSize: 14,
//                       //         fontWeight: FontWeight.w500,
//                       //         color: isDarkMode
//                       //             ? Colors.white
//                       //             : AppColors.primario300,
//                       //         height: 16.8 / 14,
//                       //         leadingDistribution: TextLeadingDistribution.even,
//                       //       ),
//                       //     ),
//                       //   ],
//                       // ),
//                       const SizedBox(
//                         height: 13,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.only(left: 18, top: 12.5),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     // Column(
//                     //   crossAxisAlignment: CrossAxisAlignment.start,
//                     //   children: [
//                     //     const Text(
//                     //       'Venta',
//                     //       style: TextStyle(
//                     //         fontSize: 12,
//                     //         fontWeight: FontWeight.w500,
//                     //         color: AppColors.ctaC300,
//                     //         height: 14.4 / 12,
//                     //         leadingDistribution: TextLeadingDistribution.even,
//                     //       ),
//                     //     ),
//                     //     const SizedBox(
//                     //       height: 24.5,
//                     //     ),
//                     //     if (bolsappNegState.lineasProfundidad?.venta != null)
//                     //       ...bolsappNegState.lineasProfundidad!.venta
//                     //           .map((elemento) => Column(
//                     //                 children: [
//                     //                   Text(
//                     //                     '${bolsappNegState.indicadorValorInternational?.moneda} ${elemento.precio.toString()}',
//                     //                     style: TextStyle(
//                     //                       fontSize: 12,
//                     //                       fontWeight: FontWeight.w500,
//                     //                       color: isDarkMode
//                     //                           ? Colors.white
//                     //                           : AppColors.primario300,
//                     //                       height: 14.4 / 12,
//                     //                       leadingDistribution:
//                     //                           TextLeadingDistribution.even,
//                     //                     ),
//                     //                   ),
//                     //                   const SizedBox(height: 20),
//                     //                 ],
//                     //               ))
//                     //           .toList(),
//                     //   ],
//                     // ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         const Text(
//                           'Cantidad',
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w500,
//                             color: AppColors.ctaC300,
//                             height: 14.4 / 12,
//                             leadingDistribution: TextLeadingDistribution.even,
//                           ),
//                         ),
//                         const SizedBox(
//                           height: 24.5,
//                         ),
//                         if (bolsappNegState.lineasProfundidad?.venta != null)
//                           ...bolsappNegState.lineasProfundidad!.venta
//                               .map((elemento) => Column(
//                                     children: [
//                                       Text(
//                                         NumberFormatter.format(
//                                             elemento.cantidad.toDouble()),
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w400,
//                                           color: isDarkMode
//                                               ? AppColors.textNoSeleccionado
//                                               : AppColors.primario300,
//                                           height: 14.4 / 12,
//                                           leadingDistribution:
//                                               TextLeadingDistribution.even,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 20),
//                                     ],
//                                   ))
//                               .toList(),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class IndicadoresCard extends ConsumerWidget {
//   const IndicadoresCard({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context, ref) {
//     final isDarkMode = ref.read(switchProvider).isDarkMode;
//     final bolsappNegState = ref.watch(bolsappNegProvider2);

//     return Container(
//       height: 204,
//       padding: const EdgeInsets.only(top: 16, right: 15, left: 15),
//       decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8),
//           color: isDarkMode
//               ? AppColors.primariosDarkPri3
//               : AppColors.grisesLightgray07),
//       child: Column(
//         children: [
//           ItemIndicador(
//               name: 'Cierre anterior',
//               value: bolsappNegState.indicadorValorInternational?.cierreAnterior
//                       .toString() ??
//                   ''),
//           ItemIndicador(
//             name: 'Precio máximo',
//             value: bolsappNegState.indicadorValorInternational?.precMaximo
//                     .toString() ??
//                 '',
//           ),
//           ItemIndicador(
//             name: 'Precio mínimo',
//             value: bolsappNegState.indicadorValorInternational?.precMinimo
//                     .toString() ??
//                 '',
//           ),
//           ItemIndicador(
//             name: 'Precio referencia',
//             value: bolsappNegState.indicadorValorInternational?.cierreAnterior
//                     .toString() ??
//                 '',
//           ),
//           ItemIndicador(
//             name: 'Cantidad Negociada',
//             value: NumberFormatter.format(bolsappNegState
//                 .indicadorValorInternational?.volSesion
//                 .toDouble()),
//             linea: false,
//           ),
//         ],
//       ),
//     );
//   }
// }

// class ItemIndicador extends ConsumerWidget {
//   const ItemIndicador({
//     super.key,
//     required this.name,
//     required this.value,
//     this.linea = true,
//   });

//   final String name;
//   final String value;
//   final bool linea;

//   @override
//   Widget build(BuildContext context, ref) {
//     final isDarkMode = ref.read(switchProvider).isDarkMode;

//     return Column(
//       children: [
//         Container(
//           height: 30,
//           decoration: BoxDecoration(
//               border: linea
//                   ? const Border(
//                       bottom: BorderSide(color: AppColors.primarioLight))
//                   : null),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 name,
//                 style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w400,
//                   color: isDarkMode ? Colors.white : AppColors.primario300,
//                   height: 14.4 / 12,
//                   leadingDistribution: TextLeadingDistribution.even,
//                 ),
//               ),
//               Text(
//                 value,
//                 style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w400,
//                   color: isDarkMode ? Colors.white : AppColors.primario300,
//                   height: 14.4 / 12,
//                   leadingDistribution: TextLeadingDistribution.even,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(
//           height: 7.5,
//         )
//       ],
//     );
//   }
// }
