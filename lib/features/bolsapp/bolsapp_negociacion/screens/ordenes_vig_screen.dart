import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/ordenes_vigentes_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/card_ord_vig.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/input_ord_vig.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/vig_ord_dialog.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class OrdenesVigScreen extends ConsumerStatefulWidget {
  final ModoCambio modoCambio;
  const OrdenesVigScreen({
    super.key,
    required this.modoCambio,
  });

  @override
  OrdenesVigScreenState createState() => OrdenesVigScreenState();
}

class OrdenesVigScreenState extends ConsumerState<OrdenesVigScreen> {
  String filtro = 'Todos';
  String selectTipoOrden = 'Limit';
  String selectTipoMercado = 'BVL';

  @override
  void initState() {
    super.initState();
    Future.microtask(() => {
          ref
              .read(bolsappInicioProvider.notifier)
              .changeModoCambio(widget.modoCambio),
          ref.read(bolsappNegProvider2.notifier).getOrdenesVigentes()
        });
  }

  changeFiltro(String text) {
    setState(() {
      filtro = text;
    });
  }

  changeSelectTipoOrden(String tipoOrden) {
    setState(() {
      selectTipoOrden = tipoOrden;
    });
  }

  changeSelectTipoMercado(String tipoMercado) {
    setState(() {
      selectTipoMercado = tipoMercado;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappNegState = ref.watch(bolsappNegProvider2);
    final bolsappInicioState = ref.watch(bolsappInicioProvider);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/bolsapp-negociacion');
      },
      child: Scaffold(
        appBar: CustomMenuBar(
          text: 'Órdenes vigentes',
          onBack: () {
            context.go('/bolsapp-negociacion');
          },
        ),
        body: Container(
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
              SliverToBoxAdapter(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20, top: 10, bottom: 10),
                    child: SizedBox(
                      height: 40,
                      width: 135,
                      child: TextButton(
                        onPressed: () {
                          ref
                              .read(bolsappNegProvider2.notifier)
                              .getOrdenesVigentes();
                        },
                        style: TextButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: AppColors.tipoCambioDark),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Actualizar',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: AppColors.estadoExito03,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                              ),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Icon(
                              Icons.refresh,
                              color: AppColors.estadoExito03,
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                sliver: SliverToBoxAdapter(
                  child: Center(
                    child: Container(
                      width: 291.5,
                      height: 46,
                      decoration: BoxDecoration(
                          color: isDarkMode
                              ? AppColors.cardDark
                              : AppColors.griseslight,
                          borderRadius: BorderRadius.circular(16)),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                ref
                                    .read(bolsappInicioProvider.notifier)
                                    .changeModoCambio(ModoCambio.local);
                                ref
                                    .read(bolsappNegProvider2.notifier)
                                    .getOrdenesVigentesLocal();
                              },
                              child: Container(
                                height: double.infinity,
                                decoration: BoxDecoration(
                                    gradient: isDarkMode
                                        ? const LinearGradient(
                                            begin: Alignment.centerLeft,
                                            end: Alignment.centerRight,
                                            transform: GradientRotation(
                                                269.69 * 3.14159 / 180),
                                            colors: [
                                              Color(0xFF1D86E7),
                                              Color(0xFF3DA1EA),
                                              Color(0xFF3DC0EA),
                                            ],
                                            stops: [0.0, 0.5683, 1.0831],
                                          )
                                        : null,
                                    color: bolsappInicioState.modoCambio ==
                                            ModoCambio.local
                                        ? AppColors.primario300
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(16)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Padding(
                                    //   padding: const EdgeInsets.only(right: 8),
                                    //   child: Container(
                                    //     height: 28,
                                    //     width: 28,
                                    //     decoration: BoxDecoration(
                                    //         color: bolsappInicioState
                                    //                     .modoCambio ==
                                    //                 ModoCambio.local
                                    //             ? isDarkMode
                                    //                 ? AppColors
                                    //                     .secundariosDark03
                                    //                 : AppColors
                                    //                     .primariosDarkPri3
                                    //             : isDarkMode
                                    //                 ? AppColors.backgroundDark
                                    //                 : Colors.white,
                                    //         borderRadius:
                                    //             BorderRadius.circular(6)),
                                    //     child: Center(
                                    //       child: Text(
                                    //         'S/',
                                    //         style: TextStyle(
                                    //           fontSize: 14,
                                    //           fontWeight: FontWeight.w500,
                                    //           color: bolsappInicioState
                                    //                       .modoCambio ==
                                    //                   ModoCambio.local
                                    //               ? isDarkMode
                                    //                   ? AppColors.neutros
                                    //                   : Colors.white
                                    //               : isDarkMode
                                    //                   ? AppColors
                                    //                       .secundariosSec08
                                    //                   : AppColors.primario300,
                                    //           height: 16.8 / 14,
                                    //           leadingDistribution:
                                    //               TextLeadingDistribution.even,
                                    //         ),
                                    //       ),
                                    //     ),
                                    //   ),
                                    // ),
                                    Text(
                                      'Nacional',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                        color: bolsappInicioState.modoCambio ==
                                                ModoCambio.local
                                            ? isDarkMode
                                                ? AppColors.neutros
                                                : AppColors.neutros
                                            : isDarkMode
                                                ? AppColors.plomo8
                                                : AppColors.primario300,
                                        height: 18 / 15,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                ref
                                    .read(bolsappInicioProvider.notifier)
                                    .changeModoCambio(ModoCambio.internacional);
                                ref
                                    .read(bolsappNegProvider2.notifier)
                                    .getOrdenesVigentesInternational();
                              },
                              child: Container(
                                height: double.infinity,
                                decoration: BoxDecoration(
                                    gradient: isDarkMode
                                        ? const LinearGradient(
                                            begin: Alignment.centerLeft,
                                            end: Alignment.centerRight,
                                            transform: GradientRotation(
                                                269.69 * 3.14159 / 180),
                                            colors: [
                                              Color(0xFF1D86E7),
                                              Color(0xFF3DA1EA),
                                              Color(0xFF3DC0EA),
                                            ],
                                            stops: [0.0, 0.5683, 1.0831],
                                          )
                                        : null,
                                    color: bolsappInicioState.modoCambio ==
                                            ModoCambio.internacional
                                        ? AppColors.primario300
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(16)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Padding(
                                    //   padding: const EdgeInsets.only(right: 8),
                                    //   child: Container(
                                    //     height: 28,
                                    //     width: 28,
                                    //     decoration: BoxDecoration(
                                    //         color: bolsappInicioState
                                    //                     .modoCambio ==
                                    //                 ModoCambio.internacional
                                    //             ? isDarkMode
                                    //                 ? AppColors
                                    //                     .secundariosDark03
                                    //                 : AppColors
                                    //                     .primariosDarkPri3
                                    //             : isDarkMode
                                    //                 ? AppColors.backgroundDark
                                    //                 : Colors.white,
                                    //         borderRadius:
                                    //             BorderRadius.circular(6)),
                                    //     child: Center(
                                    //       child: Text(
                                    //         '\$',
                                    //         style: TextStyle(
                                    //           fontSize: 16,
                                    //           fontWeight: FontWeight.w500,
                                    //           color: bolsappInicioState
                                    //                       .modoCambio ==
                                    //                   ModoCambio.internacional
                                    //               ? isDarkMode
                                    //                   ? AppColors.neutros
                                    //                   : Colors.white
                                    //               : isDarkMode
                                    //                   ? AppColors
                                    //                       .secundariosSec08
                                    //                   : AppColors.primario300,
                                    //           height: 16.8 / 14,
                                    //           leadingDistribution:
                                    //               TextLeadingDistribution.even,
                                    //         ),
                                    //       ),
                                    //     ),
                                    //   ),
                                    // ),
                                    Text(
                                      'Internacional',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                        color: bolsappInicioState.modoCambio ==
                                                ModoCambio.internacional
                                            ? isDarkMode
                                                ? AppColors.neutros
                                                : AppColors.neutros
                                            : isDarkMode
                                                ? AppColors.plomo8
                                                : AppColors.primario300,
                                        height: 18 / 15,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              // SliverToBoxAdapter(
              //   child: Container(
              //     decoration: BoxDecoration(
              //       color: isDarkMode ? Colors.transparent : Colors.white,
              //     ),
              //     padding: const EdgeInsets.only(
              //         left: 16, right: 16, top: 32, bottom: 10),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Text('Buscar órdenes vigentes por:',
              //             style: TextStyle(
              //               fontSize: 15,
              //               fontWeight: FontWeight.w500,
              //               color: isDarkMode
              //                   ? Colors.white
              //                   : AppColors.primario300,
              //               height: 18 / 15,
              //               leadingDistribution: TextLeadingDistribution.even,
              //             )),
              //       ],
              //     ),
              //   ),
              // ),
              // DecoratedSliver(
              //   decoration: BoxDecoration(
              //     color: isDarkMode ? Colors.transparent : Colors.white,
              //   ),
              //   sliver: SliverPadding(
              //     padding:
              //         const EdgeInsetsDirectional.only(start: 16, bottom: 20),
              //     sliver: SliverToBoxAdapter(
              //       child: SizedBox(
              //         height: 35,
              //         child: ListView(
              //             // itemExtent: 150,
              //             scrollDirection: Axis.horizontal,
              //             children: [
              //               FiltroHorizontal(
              //                   seleccionado: filtro == 'Todos',
              //                   label: 'Todos',
              //                   onPress: () {
              //                     changeFiltro('Todos');
              //                   }),
              //               const SizedBox(
              //                 width: 8,
              //               ),
              //               FiltroHorizontal(
              //                   seleccionado: filtro == 'Valor',
              //                   label: 'Valor',
              //                   onPress: () {
              //                     changeFiltro('Valor');
              //                   }),
              //               const SizedBox(
              //                 width: 8,
              //               ),
              //               FiltroHorizontal(
              //                   seleccionado: filtro == 'Tipo de orden',
              //                   label: 'Tipo de orden',
              //                   onPress: () {
              //                     changeFiltro('Tipo de orden');
              //                   }),
              //               const SizedBox(
              //                 width: 8,
              //               ),
              //               FiltroHorizontal(
              //                   seleccionado: filtro == 'Tipo de mercado',
              //                   label: 'Tipo de mercado',
              //                   onPress: () {
              //                     changeFiltro('Tipo de mercado');
              //                   }),
              //               const SizedBox(
              //                 width: 8,
              //               ),
              //               FiltroHorizontal(
              //                   seleccionado: filtro == 'Fecha de Registro',
              //                   label: 'Fecha de Registro',
              //                   onPress: () {
              //                     // changeFiltro('Fecha de Registro');
              //                     // showDialog(
              //                     //   context: context,
              //                     //   builder: (context) {
              //                     //     return const FechaRegistroDialog();
              //                     //   },
              //                     // );
              //                   }),
              //               const SizedBox(
              //                 width: 16,
              //               ),
              //             ]),
              //       ),
              //     ),
              //   ),
              // ),
              // if (filtro == 'Valor') const ValorOrdenFiltro(),
              // if (filtro == 'Tipo de orden')
              //   SliverToBoxAdapter(
              //     child: Container(
              //       padding: const EdgeInsets.only(
              //           left: 66, right: 66, top: 12, bottom: 12),
              //       decoration: BoxDecoration(
              //         color: isDarkMode
              //             ? AppColors.appBarDark
              //             : AppColors.primario300,
              //       ),
              //       width: double.infinity,
              //       height: 70,
              //       child: Container(
              //         padding:
              //             const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
              //         decoration: BoxDecoration(
              //           color:
              //               isDarkMode ? AppColors.backgroundDark : Colors.white,
              //           borderRadius: BorderRadius.circular(8),
              //         ),
              //         child: Row(
              //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //           children: [
              //             Expanded(
              //               child: GestureDetector(
              //                 onTap: () {
              //                   changeSelectTipoOrden('Limit');
              //                 },
              //                 child: Container(
              //                   height: double.infinity,
              //                   decoration: BoxDecoration(
              //                     gradient: isDarkMode
              //                         ? const LinearGradient(
              //                             begin: Alignment.topCenter,
              //                             end: Alignment.bottomCenter,
              //                             colors: [
              //                               Color(0xFF1D86E7),
              //                               Color(0xFF3DA1EA),
              //                               Color(0xFF3DC0EA),
              //                             ],
              //                             stops: [0, 0.5683, 1.0831],
              //                           )
              //                         : null,
              //                     color: selectTipoOrden == 'Limit'
              //                         ? AppColors.ctaC300
              //                         : Colors.transparent,
              //                     borderRadius: BorderRadius.circular(6),
              //                   ),
              //                   child: Center(
              //                     child: Text('Limit',
              //                         style: TextStyle(
              //                           fontSize: 14,
              //                           fontWeight: selectTipoOrden == 'Limit'
              //                               ? FontWeight.w500
              //                               : FontWeight.w400,
              //                           color: selectTipoOrden == 'Limit'
              //                               ? Colors.white
              //                               : isDarkMode
              //                                   ? Colors.white
              //                                   : AppColors.primario300,
              //                           height: 16.8 / 14,
              //                           leadingDistribution:
              //                               TextLeadingDistribution.even,
              //                         )),
              //                   ),
              //                 ),
              //               ),
              //             ),
              //             const SizedBox(
              //               width: 10,
              //             ),
              //             Expanded(
              //               child: GestureDetector(
              //                 onTap: () {
              //                   changeSelectTipoOrden('Market');
              //                 },
              //                 child: Container(
              //                   height: double.infinity,
              //                   decoration: BoxDecoration(
              //                     gradient: isDarkMode
              //                         ? const LinearGradient(
              //                             begin: Alignment.topCenter,
              //                             end: Alignment.bottomCenter,
              //                             colors: [
              //                               Color(0xFF1D86E7),
              //                               Color(0xFF3DA1EA),
              //                               Color(0xFF3DC0EA),
              //                             ],
              //                             stops: [0, 0.5683, 1.0831],
              //                           )
              //                         : null,
              //                     color: selectTipoOrden == 'Market'
              //                         ? AppColors.ctaC300
              //                         : Colors.transparent,
              //                     borderRadius: BorderRadius.circular(6),
              //                   ),
              //                   child: Center(
              //                     child: Text('Market',
              //                         style: TextStyle(
              //                           fontSize: 14,
              //                           fontWeight: selectTipoOrden == 'Market'
              //                               ? FontWeight.w500
              //                               : FontWeight.w400,
              //                           color: selectTipoOrden == 'Market'
              //                               ? Colors.white
              //                               : isDarkMode
              //                                   ? Colors.white
              //                                   : AppColors.primario300,
              //                           height: 16.8 / 14,
              //                           leadingDistribution:
              //                               TextLeadingDistribution.even,
              //                         )),
              //                   ),
              //                 ),
              //               ),
              //             )
              //           ],
              //         ),
              //       ),
              //     ),
              //   ),
              // if (filtro == 'Tipo de mercado')
              //   SliverToBoxAdapter(
              //     child: Container(
              //       padding: const EdgeInsets.only(
              //           left: 13, right: 13, top: 12, bottom: 12),
              //       decoration: BoxDecoration(
              //         color: isDarkMode
              //             ? AppColors.appBarDark
              //             : AppColors.primario300,
              //       ),
              //       width: double.infinity,
              //       height: 70,
              //       child: Container(
              //         padding:
              //             const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
              //         decoration: BoxDecoration(
              //           color:
              //               isDarkMode ? AppColors.backgroundDark : Colors.white,
              //           borderRadius: BorderRadius.circular(8),
              //         ),
              //         child: Row(
              //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //           children: [
              //             Expanded(
              //               child: GestureDetector(
              //                 onTap: () {
              //                   changeSelectTipoMercado('BVL');
              //                 },
              //                 child: Container(
              //                   height: double.infinity,
              //                   decoration: BoxDecoration(
              //                     gradient: isDarkMode
              //                         ? const LinearGradient(
              //                             begin: Alignment.topCenter,
              //                             end: Alignment.bottomCenter,
              //                             colors: [
              //                               Color(0xFF1D86E7),
              //                               Color(0xFF3DA1EA),
              //                               Color(0xFF3DC0EA),
              //                             ],
              //                             stops: [0, 0.5683, 1.0831],
              //                             transform: GradientRotation(269.69 *
              //                                 (3.1415 /
              //                                     180)), // Conversión de grados a radianes
              //                           )
              //                         : null,
              //                     color: selectTipoMercado == 'BVL'
              //                         ? AppColors.ctaC300
              //                         : Colors.transparent,
              //                     borderRadius: BorderRadius.circular(6),
              //                   ),
              //                   child: Center(
              //                     child: Text('BVL',
              //                         style: TextStyle(
              //                           fontSize: 14,
              //                           fontWeight: selectTipoMercado == 'BVL'
              //                               ? FontWeight.w500
              //                               : FontWeight.w400,
              //                           color: selectTipoMercado == 'BVL'
              //                               ? Colors.white
              //                               : isDarkMode
              //                                   ? Colors.white
              //                                   : AppColors.primario300,
              //                           height: 16.8 / 14,
              //                           leadingDistribution:
              //                               TextLeadingDistribution.even,
              //                         )),
              //                   ),
              //                 ),
              //               ),
              //             ),
              //             const SizedBox(
              //               width: 10,
              //             ),
              //             Expanded(
              //               child: GestureDetector(
              //                 onTap: () {
              //                   changeSelectTipoMercado('StoneX');
              //                 },
              //                 child: Container(
              //                   height: double.infinity,
              //                   decoration: BoxDecoration(
              //                     gradient: isDarkMode
              //                         ? const LinearGradient(
              //                             begin: Alignment.topCenter,
              //                             end: Alignment.bottomCenter,
              //                             colors: [
              //                               Color(0xFF1D86E7),
              //                               Color(0xFF3DA1EA),
              //                               Color(0xFF3DC0EA),
              //                             ],
              //                             stops: [0, 0.5683, 1.0831],
              //                             transform: GradientRotation(269.69 *
              //                                 (3.1415 /
              //                                     180)), // Conversión de grados a radianes
              //                           )
              //                         : null,
              //                     color: selectTipoMercado == 'StoneX'
              //                         ? AppColors.ctaC300
              //                         : Colors.transparent,
              //                     borderRadius: BorderRadius.circular(6),
              //                   ),
              //                   child: Center(
              //                     child: Text('StoneX',
              //                         style: TextStyle(
              //                           fontSize: 14,
              //                           fontWeight: selectTipoMercado == 'StoneX'
              //                               ? FontWeight.w500
              //                               : FontWeight.w400,
              //                           color: selectTipoMercado == 'StoneX'
              //                               ? Colors.white
              //                               : isDarkMode
              //                                   ? Colors.white
              //                                   : AppColors.primario300,
              //                           height: 16.8 / 14,
              //                           leadingDistribution:
              //                               TextLeadingDistribution.even,
              //                         )),
              //                   ),
              //                 ),
              //               ),
              //             ),
              //             const SizedBox(
              //               width: 10,
              //             ),
              //             Expanded(
              //               child: GestureDetector(
              //                 onTap: () {
              //                   changeSelectTipoMercado('Canaccord');
              //                 },
              //                 child: Container(
              //                   height: double.infinity,
              //                   decoration: BoxDecoration(
              //                     gradient: isDarkMode
              //                         ? const LinearGradient(
              //                             begin: Alignment.topCenter,
              //                             end: Alignment.bottomCenter,
              //                             colors: [
              //                               Color(0xFF1D86E7),
              //                               Color(0xFF3DA1EA),
              //                               Color(0xFF3DC0EA),
              //                             ],
              //                             stops: [0, 0.5683, 1.0831],
              //                             transform: GradientRotation(269.69 *
              //                                 (3.1415 /
              //                                     180)), // Conversión de grados a radianes
              //                           )
              //                         : null,
              //                     color: selectTipoMercado == 'Canaccord'
              //                         ? AppColors.ctaC300
              //                         : Colors.transparent,
              //                     borderRadius: BorderRadius.circular(6),
              //                   ),
              //                   child: Center(
              //                     child: Text('Canaccord',
              //                         style: TextStyle(
              //                           fontSize: 14,
              //                           fontWeight:
              //                               selectTipoMercado == 'Canaccord'
              //                                   ? FontWeight.w500
              //                                   : FontWeight.w400,
              //                           color: selectTipoMercado == 'Canaccord'
              //                               ? Colors.white
              //                               : isDarkMode
              //                                   ? Colors.white
              //                                   : AppColors.primario300,
              //                           height: 16.8 / 14,
              //                           leadingDistribution:
              //                               TextLeadingDistribution.even,
              //                         )),
              //                   ),
              //                 ),
              //               ),
              //             )
              //           ],
              //         ),
              //       ),
              //     ),
              //   ),
              // if (filtro == 'Fecha de Registro')
              //   SliverToBoxAdapter(
              //     child: Container(
              //       padding: const EdgeInsets.only(
              //           left: 13, right: 13, top: 12, bottom: 12),
              //       decoration: BoxDecoration(
              //         color: isDarkMode
              //             ? AppColors.appBarDark
              //             : AppColors.primario300,
              //       ),
              //       width: double.infinity,
              //       height: 70,
              //       child: Container(
              //         padding:
              //             const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
              //         decoration: BoxDecoration(
              //           color:
              //               isDarkMode ? AppColors.backgroundDark : Colors.white,
              //           borderRadius: BorderRadius.circular(8),
              //         ),
              //         child: Row(
              //           crossAxisAlignment: CrossAxisAlignment.center,
              //           children: [
              //             RichText(
              //               text: TextSpan(
              //                 children: [
              //                   TextSpan(
              //                     text: 'Desde:',
              //                     style: TextStyle(
              //                       fontSize: 14,
              //                       fontWeight: FontWeight.w400,
              //                       color: isDarkMode
              //                           ? AppColors.coloresBolsapp01
              //                           : AppColors.ctaC300,
              //                       height: 16.8 / 14,
              //                       leadingDistribution:
              //                           TextLeadingDistribution.even,
              //                     ),
              //                   ),
              //                   // TextSpan(
              //                   //   text:
              //                   //       ' ${DateFormat('dd/MM/yyyy').format(bolsappNegState.fechaDesde ?? DateTime.now())}',
              //                   //   style: TextStyle(
              //                   //     fontSize: 16,
              //                   //     fontWeight: FontWeight.w500,
              //                   //     color: isDarkMode
              //                   //         ? Colors.white
              //                   //         : AppColors.primario300,
              //                   //     height: 19.2 / 16,
              //                   //     leadingDistribution:
              //                   //         TextLeadingDistribution.even,
              //                   //   ),
              //                   // ),
              //                 ],
              //               ),
              //             ),
              //             const Spacer(),
              //             RichText(
              //               text: TextSpan(
              //                 children: [
              //                   TextSpan(
              //                     text: 'Hasta:',
              //                     style: TextStyle(
              //                       fontSize: 14,
              //                       fontWeight: FontWeight.w400,
              //                       color: isDarkMode
              //                           ? AppColors.coloresBolsapp01
              //                           : AppColors.ctaC300,
              //                       height: 16.8 / 14,
              //                       leadingDistribution:
              //                           TextLeadingDistribution.even,
              //                     ),
              //                   ),
              //                   // TextSpan(
              //                   //   text:
              //                   //       ' ${DateFormat('dd/MM/yyyy').format(bolsappNegState.fechaHasta ?? DateTime.now())}',
              //                   //   style: TextStyle(
              //                   //     fontSize: 16,
              //                   //     fontWeight: FontWeight.w500,
              //                   //     color: isDarkMode
              //                   //         ? Colors.white
              //                   //         : AppColors.primario300,
              //                   //     height: 19.2 / 16,
              //                   //     leadingDistribution:
              //                   //         TextLeadingDistribution.even,
              //                   //   ),
              //                   // ),
              //                 ],
              //               ),
              //             ),
              //             Padding(
              //               padding: const EdgeInsets.only(left: 15),
              //               child: SvgPicture.asset(
              //                   'assets/icons/x_circle_solid.svg',
              //                   width: 24,
              //                   height: 24,
              //                   colorFilter: ColorFilter.mode(
              //                       isDarkMode
              //                           ? AppColors.coloresBolsapp01
              //                           : AppColors.primario300,
              //                       BlendMode.srcIn)),
              //             )
              //           ],
              //         ),
              //       ),
              //     ),
              //   ),
              DecoratedSliver(
                decoration: BoxDecoration(
                    color: isDarkMode
                        ? AppColors.primariosDarkPri4
                        : AppColors.casiBlanco2),
                sliver: SliverPadding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 17,
                    vertical: 20,
                  ),
                  sliver: SliverList.separated(
                    itemBuilder: (context, index) {
                      final OrdenVigente orden =
                          bolsappNegState.ordenesVigentes[index];
                      return CardOrdVig(
                          ordenVigente: orden,
                          function: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return VigOrdDialog(
                                  ordenVigente: orden,
                                );
                              },
                            );
                          });
                    },
                    separatorBuilder: (context, index) {
                      return const SizedBox(
                        height: 16,
                      );
                    },
                    itemCount: bolsappNegState.ordenesVigentes.length,
                  ),
                ),
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Container(
                  color: isDarkMode
                      ? AppColors.primariosDarkPri4
                      : AppColors.casiBlanco2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ValorOrdenFiltro extends ConsumerWidget {
  const ValorOrdenFiltro({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
        ),
        color: AppColors.primario300,
        width: double.infinity,
        height: 74,
        child: Row(
          children: [
            Expanded(child: InputOrdVig(value: '', onChanged: (value) {})),
            const SizedBox(
              width: 23,
            ),
            GestureDetector(
              onTap: () {},
              child: Text('Cancelar',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? AppColors.casiBlanco2 : Colors.white,
                    height: 16 / 16,
                    leadingDistribution: TextLeadingDistribution.even,
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
