import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/confirmacion_orden_dialog_local.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/confirmacion_orden_dialog_2_local.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/filtro_fecha_vencimiento.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/input_cantidad_bolsapp.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/input_fecha_vencimiento_bolsapp.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/input_precio_bolsapp.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/tipo_orden_dialog.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/tipo_vigencia_dialog.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_tipo_orden.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_tipo_vigencia.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:visibility_detector/visibility_detector.dart';

class BolsappIngresoOrdenLocalScreen extends ConsumerStatefulWidget {
  const BolsappIngresoOrdenLocalScreen({super.key});

  @override
  BolsappIngresoOrdenLocalScreenState createState() =>
      BolsappIngresoOrdenLocalScreenState();
}

class BolsappIngresoOrdenLocalScreenState
    extends ConsumerState<BolsappIngresoOrdenLocalScreen> {
  Timer? _timer;
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      if (ref.read(bolsappNegProvider2).ordenAccion == OrdenAccion.enviar) {
        obtenerValor();
        obtenerCartera();
        ref.read(bolsappNegProvider2.notifier).initDataIngresoOrden();
      } else {
        ref.read(bolsappNegProvider2.notifier).initDataModificarOrden();
      }
    });
  }

  autoUpdate() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      obtenerValor();
      obtenerCartera();
    });
  }

  obtenerValor() async {
    await ref.read(bolsappNegProvider2.notifier).getIndicadoresValorCorebit();
  }

  obtenerCartera() async {
    await ref.read(bolsappNegProvider2.notifier).obtenerCantAccionesLocal();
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

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Registre su orden',
        onBack: () {
          context.pop();
        },
      ),
      body: VisibilityDetector(
        key: const Key('ingreso - local'),
        onVisibilityChanged: (VisibilityInfo info) {
          if (info.visibleFraction > 0) {
            autoUpdate();
            // print("El widget es visible ingreso: ${info.visibleFraction * 100}%");
          } else {
            // print("El widget no es visible ingreso");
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
                color: isDarkMode ? Colors.transparent : AppColors.casiBlanco2,
                width: 2.0,
              ),
            ),
          ),
          // child: const WebViewFromAssets(),
          child: const CustomScrollView(
            slivers: [
              DetalleValor(),
              RegistroOrden(),
            ],
          ),
        ),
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
    final bolsappNegState = ref.watch(bolsappNegProvider2);

    return SliverPadding(
      padding:
          const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 10),
      sliver: DecoratedSliver(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isDarkMode ? AppColors.cardDark : Colors.white),
        sliver: SliverToBoxAdapter(
          child: Container(
            padding:
                const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 16),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Image.network(
                        'https://www.grupocoril.com/uploads/sab/dma-sab/${bolsappNegState.indicadorValorCorebit?.valor.toLowerCase()}.png',
                        fit: BoxFit.cover,
                        height: 50,
                        width: 50,
                        errorBuilder: (context, error, stackTrace) {
                          // En caso de error 404 u otro tipo de fallo, cargamos la imagen por defecto
                          return Image.network(
                            'https://financialmodelingprep.com/image-stock/${bolsappNegState.indicadorValorCorebit?.valor.toUpperCase()}.png',
                            fit: BoxFit.cover,
                            height: 50,
                            width: 50,
                            errorBuilder: (context, error, stackTrace) {
                              // En caso de error 404 u otro tipo de fallo, cargamos la imagen por defecto
                              return Image.network(
                                'https://www.grupocoril.com/uploads/sab/dma-sab/icon-bolsapp-lite.png',
                                fit: BoxFit.cover,
                                height: 50,
                                width: 50,
                              );
                            },
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            bolsappNegState.indicadorValorCorebit?.valor ?? '',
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
                          Text(
                            bolsappNegState.indicadorValorCorebit?.desValor ??
                                '',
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
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${bolsappNegState.indicadorValorCorebit?.moneda ?? ''} ${bolsappNegState.indicadorValorCorebit?.valor1 == 0 ? '' : NumberFormatter.format(bolsappNegState.indicadorValorCorebit?.valor1)}',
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
                        const SizedBox(
                          height: 4,
                        ),
                        Text(
                          '${bolsappNegState.indicadorValorCorebit?.variacion == 0 ? '' : NumberFormatter.format(bolsappNegState.indicadorValorCorebit?.variacion)}%',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: (bolsappNegState.indicadorValorCorebit
                                        ?.variacion.isNegative ??
                                    false)
                                ? AppColors.estadosError01
                                : AppColors.estadoExito,
                            height: 12 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(
                  height: 15,
                ),
                if (bolsappNegState.lineasProfundidad != null) ...[
                  Container(
                    width: double.infinity,
                    height: 1,
                    color: AppColors.primarioLight,
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Mejor compra',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      Text(
                        'Mejor venta',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  Row(
                    children: [
                      Text(
                        '${bolsappNegState.indicadorValorCorebit?.moneda ?? ''} ${bolsappNegState.mejorCompraItem?.precio ?? ''}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isDarkMode
                              ? AppColors.estadoExito03
                              : AppColors.estadoExito,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          // Padding(
                          //   padding: const EdgeInsets.only(right: 8),
                          //   child: SvgPicture.asset(
                          //       'assets/icons/trend-up-01.svg',
                          //       height: 16,
                          //       width: 16,
                          //       colorFilter: ColorFilter.mode(
                          //           isDarkMode
                          //               ? AppColors.secundariosSec08
                          //               : AppColors.primarioLight,
                          //           BlendMode.srcIn)),
                          // ),
                          Text(
                            NumberFormatter.format(bolsappNegState
                                .mejorCompraItem?.cantidad
                                .toDouble()),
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
                        ],
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          // Padding(
                          //   padding: const EdgeInsets.only(right: 8),
                          //   child: SvgPicture.asset(
                          //       'assets/icons/trend-up-01.svg',
                          //       height: 16,
                          //       width: 16,
                          //       colorFilter: ColorFilter.mode(
                          //           isDarkMode
                          //               ? AppColors.secundariosSec08
                          //               : AppColors.primarioLight,
                          //           BlendMode.srcIn)),
                          // ),
                          Text(
                            NumberFormatter.format(bolsappNegState
                                .mejorVentaItem?.cantidad
                                .toDouble()),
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
                        ],
                      ),
                      const Spacer(),
                      Text(
                        '${bolsappNegState.indicadorValorCorebit?.moneda ?? ''} ${bolsappNegState.mejorVentaItem?.precio ?? ''}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.estadosError01,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 14,
                  ),
                  Container(
                    width: double.infinity,
                    height: 1,
                    color: AppColors.primarioLight,
                  ),
                ],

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

class RegistroOrden extends ConsumerStatefulWidget {
  const RegistroOrden({
    super.key,
  });

  @override
  RegistroOrdenState createState() => RegistroOrdenState();
}

class RegistroOrdenState extends ConsumerState<RegistroOrden> {
  String enCartera = '';
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref
          .read(bolsappNegProvider2.notifier)
          .obtenerCantAccionesLocal()
          .then((value) {
        setState(() {
          enCartera = value ?? '0';
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappNegState = ref.watch(bolsappNegProvider2);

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
                      tipoOrden: bolsappNegState.negociacionPrecio?.valor ?? '',
                      function: () async {
                        if (bolsappNegState.ordenAccion == OrdenAccion.enviar) {
                          await ref
                              .read(bolsappNegProvider2.notifier)
                              .getNegociacionPrecios();
                          if (!context.mounted) return;
                          showDialog(
                            context: context,
                            builder: (context) {
                              return const TipoOrdenDialog();
                            },
                          );
                        }
                      }),
                  const SizedBox(
                    height: 24,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: InputCantidadBolsapp(
                            ordenCantidad:
                                bolsappNegState.cantidadOrden.toString(),
                            onChangedordenCantidad: (ordenCantidad) {
                              ref
                                  .read(bolsappNegProvider2.notifier)
                                  .changeCantidadOrden(ordenCantidad);
                            }),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: InputPrecioBolsapp(
                            enable: bolsappNegState.negociacionPrecio?.codigo !=
                                '1',
                            ordenPrecio:
                                bolsappNegState.negociacionPrecio?.codigo != '1'
                                    ? bolsappNegState.precioOrden.toString()
                                    : 'Mercado',
                            onChangedordenPrecio: (ordenPrecio) {
                              ref
                                  .read(bolsappNegProvider2.notifier)
                                  .changePrecioOrden(bolsappNegState
                                              .negociacionPrecio?.codigo !=
                                          '1'
                                      ? ordenPrecio
                                      : bolsappNegState.precioOrden.toString());
                            }),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  InputPrecioBolsapp(
                    enable: false,
                    ordenPrecio: enCartera,
                    onChangedordenPrecio: (text) {},
                    labelText: 'En cartera',
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  InputTipoVigencia(
                      tipoVigencia:
                          bolsappNegState.tipoVigencia?.descripcion ?? '',
                      function: () async {
                        if (bolsappNegState.ordenAccion == OrdenAccion.enviar) {
                          await ref
                              .read(bolsappNegProvider2.notifier)
                              .getTiposVigencia();
                          if (!context.mounted) return;
                          showDialog(
                            context: context,
                            builder: (context) {
                              return const TipoVigenciaDialog();
                            },
                          );
                        }
                      }),
                  const SizedBox(
                    height: 24,
                  ),
                  if (bolsappNegState.tipoVigencia?.codigo == '1')
                    InputFechaVencimientoBolsapp(
                        fechaVencimiento:
                            bolsappNegState.fechaVencimiento == null
                                ? 'dd/mm/aaaa'
                                : DateFormat('dd/MM/yyyy')
                                    .format(bolsappNegState.fechaVencimiento!),
                        function: () {
                          if (bolsappNegState.ordenAccion ==
                              OrdenAccion.enviar) {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return const FiltroFechaVencimiento();
                              },
                            );
                          }
                        }),
                  const SizedBox(
                    height: 44,
                  ),
                  ButtonSession(
                    colorBackground:
                        bolsappNegState.tipoAccion == TipoAccion.comprar
                            ? AppColors.estadoExito
                            : Colors.transparent,
                    colorBorder:
                        bolsappNegState.tipoAccion == TipoAccion.comprar
                            ? AppColors.estadoExito
                            : AppColors.secundariosSec201,
                    colorText: bolsappNegState.tipoAccion == TipoAccion.comprar
                        ? AppColors.white
                        : AppColors.secundariosSec201,
                    textButton:
                        bolsappNegState.ordenAccion == OrdenAccion.enviar
                            ? bolsappNegState.tipoAccion == TipoAccion.comprar
                                ? 'COMPRAR'
                                : 'VENDER'
                            : bolsappNegState.tipoAccion == TipoAccion.comprar
                                ? 'MODIFICAR COMPRA'
                                : 'MODIFICAR VENTA',
                    functionButton: () {
                      if (bolsappNegState.cantidadOrden == '' ||
                          bolsappNegState.precioOrden == '' ||
                          (bolsappNegState.tipoVigencia?.codigo == '1' &&
                              bolsappNegState.fechaVencimiento == null) ||
                          (bolsappNegState.tipoVigencia == null)) {
                        ref.read(snackbarProvider.notifier).showSnackbar(
                            'Completar todos los datos', SnackbarType.info);
                      } else {
                        if (bolsappNegState.precioOrden == 'Mercado') {
                          ref
                              .read(bolsappNegProvider2.notifier)
                              .obtenerComisionesLocal();
                          showDialog(
                            context: context,
                            useRootNavigator: true,
                            useSafeArea: false,
                            builder: (context) {
                              return const ConfirmacionOrdenDialog2Local();
                            },
                          );
                        }
                        double cotizacion =
                            bolsappNegState.indicadorValorCorebit!.valor1;

                        double precioOrden =
                            double.parse(bolsappNegState.precioOrden!);

                        if ((precioOrden >= cotizacion * 1.25 ||
                            precioOrden <= cotizacion * 0.75)) {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return const ConfirmacionOrdenDialogLocal();
                            },
                          );
                        } else {
                          ref
                              .read(bolsappNegProvider2.notifier)
                              .obtenerComisionesLocal();
                          showDialog(
                            context: context,
                            useSafeArea: false,
                            useRootNavigator: true,
                            builder: (context) {
                              return const ConfirmacionOrdenDialog2Local();
                            },
                          );
                        }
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
