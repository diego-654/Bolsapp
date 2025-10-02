import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/providers/ordn_inme_provider.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/fecha_vencimiento_dialog.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_cantidad_orden.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_fecha_vencimiento.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_precio_orden.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_tipo_orden.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_tipo_vigencia.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/tipo_ordenes_dialog2.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/tipos_vigencia_dialog.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class IngresoOrdenMobileView extends ConsumerStatefulWidget {
  const IngresoOrdenMobileView({super.key});

  @override
  IngresoOrdenMobileViewState createState() => IngresoOrdenMobileViewState();
}

class IngresoOrdenMobileViewState
    extends ConsumerState<IngresoOrdenMobileView> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      if (ref.read(ordnInmeProvider).tipoAccion == null) {
        context.go('/ord-no-inme/ingreso');
      } else {
        ref.read(ordnInmeProvider.notifier).initDataIngresoOrden();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Registre su orden',
        onBack: () {
          AppRouter.pop('/ord-no-inme/buscador');
        },
      ),
      body: Container(
        decoration: BoxDecoration(
          color:
              isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
          border: Border(
            top: BorderSide(
              color: isDarkMode ? Colors.transparent : AppColors.casiBlanco2,
              width: 2.0,
            ),
          ),
        ),
        child: const CustomScrollView(
          slivers: [
            DetalleValor(),
            RegistroOrden(),
          ],
        ),
      ),
    );
  }
}

class RegistroOrden extends ConsumerWidget {
  const RegistroOrden({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final ordnInmeState = ref.watch(ordnInmeProvider);

    return SliverPadding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: 12),
      sliver: DecoratedSliver(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white),
        sliver: SliverFillRemaining(
            hasScrollBody: false,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              child: Column(
                children: [
                  Text(
                    'Registre su orden',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  InputTipoOrden(
                      tipoOrden: ordnInmeState.negociacionPrecio?.valor ?? '',
                      function: () async {
                        await ref
                            .read(ordnInmeProvider.notifier)
                            .getNegociacionPrecios();
                        if (!context.mounted) return;
                        showDialog(
                          context: context,
                          builder: (context) {
                            return const TipoOrdenesDialog2();
                          },
                        );
                      }),
                  const SizedBox(
                    height: 24,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: InputCantidadOrden(
                            ordenCantidad: ordnInmeState.cantidadOrden,
                            onChangedordenCantidad: (ordenCantidad) {
                              ref
                                  .read(ordnInmeProvider.notifier)
                                  .changeCantidadOrden(ordenCantidad);
                            }),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: InputPrecioOrden(
                            ordenPrecio: ordnInmeState.precioOrden,
                            onChangedordenPrecio: (ordenPrecio) {
                              ref
                                  .read(ordnInmeProvider.notifier)
                                  .changePrecioOrden(ordenPrecio);
                            }),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  InputTipoVigencia(
                      tipoVigencia:
                          ordnInmeState.tipoVigencia?.descripcion ?? '',
                      function: () async {
                        await ref
                            .read(ordnInmeProvider.notifier)
                            .getTiposVigencia();
                        if (!context.mounted) return;
                        showDialog(
                          context: context,
                          builder: (context) {
                            return const TiposVigenciaDialog();
                          },
                        );
                      }),
                  const SizedBox(
                    height: 24,
                  ),
                  if (ordnInmeState.tipoVigencia?.codigo == 'GTD')
                    InputFechaVencimiento(
                        fechaVencimiento: ordnInmeState.fechaVencimiento == null
                            ? 'dd/mm/aaaa'
                            : DateFormat('dd/MM/yyyy')
                                .format(ordnInmeState.fechaVencimiento!),
                        function: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return const FechaVencimientoDialog();
                            },
                          );
                        }),
                  const SizedBox(
                    height: 44,
                  ),
                  ButtonSession(
                    textButton: ordnInmeState.tipoAccion == TipoAccion.comprar
                        ? 'COMPRAR'
                        : 'VENDER',
                    functionButton: () {
                      if (ordnInmeState.cantidadOrden == '' ||
                          ordnInmeState.precioOrden == '' ||
                          (ordnInmeState.tipoVigencia?.codigo == 'GTD' &&
                              ordnInmeState.fechaVencimiento == null)) {
                        ref.read(snackbarProvider.notifier).showSnackbar(
                            'Completar todos los datos', SnackbarType.info);
                      } else {
                        ref.read(ordnInmeProvider.notifier).crearOrden();
                      }
                    },
                  ),
                ],
              ),
            )),
      ),
    );
  }
}

class DetalleValor extends ConsumerWidget {
  const DetalleValor({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final valorNegociacion = ref.watch(ordnInmeProvider).valorNegociacion;

    return SliverPadding(
      padding:
          const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 10),
      sliver: DecoratedSliver(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isDarkMode ? AppColors.cardDark : Colors.white),
        sliver: SliverToBoxAdapter(
          child: Container(
            constraints: const BoxConstraints(minHeight: 90),
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Image.network(
                        valorNegociacion?.urlImage ??
                            'assets/icons/falabella.svg',
                        fit: BoxFit.cover,
                        height: 50,
                        width: 50,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          valorNegociacion?.titulo ?? '',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 19.2 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        SizedBox(
                          width: 130,
                          child: Text(
                            valorNegociacion?.emisor ?? '',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 14.4 / 12,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${valorNegociacion?.tipoMoneda == 'USD' ? 'US\$' : 'S/.'}   ${valorNegociacion?.precioActual}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 19.2 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        // const SizedBox(
                        //   height: 4,
                        // ),
                        // const Text(
                        //   '2.201%',
                        //   style: TextStyle(
                        //     fontSize: 12,
                        //     fontWeight: FontWeight.w500,
                        //     color: AppColors.estadoExito,
                        //     height: 12 / 12,
                        //     leadingDistribution: TextLeadingDistribution.even,
                        //   ),
                        // ),
                      ],
                    )
                  ],
                ),
                const SizedBox(
                  height: 15,
                ),
                // Container(
                //   width: double.infinity,
                //   height: 1,
                //   color: AppColors.primarioLight,
                // ),
                // const SizedBox(
                //   height: 12,
                // ),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Text(
                //       'Mejor compra',
                //       style: TextStyle(
                //         fontSize: 12,
                //         fontWeight: FontWeight.w400,
                //         color: switchState.isDarkMode
                //             ? Colors.white
                //             : AppColors.primario300,
                //         height: 14.4 / 12,
                //         leadingDistribution: TextLeadingDistribution.even,
                //       ),
                //     ),
                //     Text(
                //       'Mejor venta',
                //       style: TextStyle(
                //         fontSize: 12,
                //         fontWeight: FontWeight.w400,
                //         color: switchState.isDarkMode
                //             ? Colors.white
                //             : AppColors.primario300,
                //         height: 14.4 / 12,
                //         leadingDistribution: TextLeadingDistribution.even,
                //       ),
                //     ),
                //   ],
                // ),
                // const SizedBox(
                //   height: 7,
                // ),
                // Row(
                //   children: [
                //     Text(
                //       'S/. 6.56 ',
                //       style: TextStyle(
                //         fontSize: 14,
                //         fontWeight: FontWeight.w500,
                //         color: switchState.isDarkMode
                //             ? AppColors.estadoExito03
                //             : AppColors.estadoExito,
                //         height: 16.8 / 14,
                //         leadingDistribution: TextLeadingDistribution.even,
                //       ),
                //     ),
                //     const Spacer(),
                //     Row(
                //       children: [
                //         Padding(
                //           padding: const EdgeInsets.only(right: 8),
                //           child: SvgPicture.asset(
                //               'assets/icons/trend-up-01.svg',
                //               height: 16,
                //               width: 16,
                //               colorFilter: ColorFilter.mode(
                //                   switchState.isDarkMode
                //                       ? AppColors.secundariosSec08
                //                       : AppColors.primarioLight,
                //                   BlendMode.srcIn)),
                //         ),
                //         Text(
                //           '3724',
                //           style: TextStyle(
                //             fontSize: 12,
                //             fontWeight: FontWeight.w400,
                //             color: switchState.isDarkMode
                //                 ? Colors.white
                //                 : AppColors.primario300,
                //             height: 14.4 / 12,
                //             leadingDistribution: TextLeadingDistribution.even,
                //           ),
                //         ),
                //       ],
                //     ),
                //     const Spacer(),
                //     Row(
                //       children: [
                //         Padding(
                //           padding: const EdgeInsets.only(right: 8),
                //           child: SvgPicture.asset(
                //               'assets/icons/trend-up-01.svg',
                //               height: 16,
                //               width: 16,
                //               colorFilter: ColorFilter.mode(
                //                   switchState.isDarkMode
                //                       ? AppColors.secundariosSec08
                //                       : AppColors.primarioLight,
                //                   BlendMode.srcIn)),
                //         ),
                //         Text(
                //           '3724',
                //           style: TextStyle(
                //             fontSize: 12,
                //             fontWeight: FontWeight.w400,
                //             color: switchState.isDarkMode
                //                 ? Colors.white
                //                 : AppColors.primario300,
                //             height: 14.4 / 12,
                //             leadingDistribution: TextLeadingDistribution.even,
                //           ),
                //         ),
                //       ],
                //     ),
                //     const Spacer(),
                //     const Text(
                //       'S/. 6.56',
                //       style: TextStyle(
                //         fontSize: 14,
                //         fontWeight: FontWeight.w500,
                //         color: AppColors.estadosError01,
                //         height: 16.8 / 14,
                //         leadingDistribution: TextLeadingDistribution.even,
                //       ),
                //     ),
                //   ],
                // ),
                // const SizedBox(
                //   height: 14,
                // ),
                // Container(
                //   width: double.infinity,
                //   height: 1,
                //   color: AppColors.primarioLight,
                // ),
                // const SizedBox(
                //   height: 24,
                // ),
                // const Text(
                //   'Ver detalle de valor',
                //   style: TextStyle(
                //     decoration: TextDecoration.underline,
                //     decorationColor: AppColors.ctaC300,
                //     fontSize: 14,
                //     fontWeight: FontWeight.w500,
                //     color: AppColors.ctaC300,
                //     height: 14 / 14,
                //     leadingDistribution: TextLeadingDistribution.even,
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
