import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/listado_valores_internacional_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_international_deetail_provider.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/confirmacion_orden_dialog_internacional.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/confirmacion_orden_dialog_2_internacional.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/input_cantidad_bolsapp.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/input_precio_bolsapp.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/tipo_orden_dialog.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_tipo_orden.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:visibility_detector/visibility_detector.dart';

class BolsappIngresoOrdenInternationalScreen extends ConsumerStatefulWidget {
  const BolsappIngresoOrdenInternationalScreen({super.key});

  @override
  BolsappIngresoOrdenInternationalScreenState createState() =>
      BolsappIngresoOrdenInternationalScreenState();
}

class BolsappIngresoOrdenInternationalScreenState
    extends ConsumerState<BolsappIngresoOrdenInternationalScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      if (ref.read(bolsappNegProvider2).ordenAccion == OrdenAccion.enviar) {
        ref.read(bolsappNegProvider2.notifier).initDataIngresoOrden();
      } else {
        ref.read(bolsappNegProvider2.notifier).initDataModificarOrden();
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
          context.pop();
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

class DetalleValor extends ConsumerStatefulWidget {
  const DetalleValor({
    super.key,
  });

  @override
  DetalleValorState createState() => DetalleValorState();
}

class DetalleValorState extends ConsumerState<DetalleValor> {
  ValorInternacionalDetails? detalle;
  bool isLoading = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // ref.invalidate(internationalDetailsCache);
    obtenerDetalle();
    obtenerCartera();
  }

  autoUpdate() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      obtenerDetalle();
      obtenerCartera();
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
    //     'Nuevo valor: ${bolsappNegState.valorInternational?.symbol01} - ingreso');
    setState(() {
      isLoading = false;
    });
  }

  obtenerCartera() async {
    await ref
        .read(bolsappNegProvider2.notifier)
        .obtenerCantAccionesInternacional();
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

    return SliverPadding(
      padding:
          const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 10),
      sliver: DecoratedSliver(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isDarkMode ? AppColors.cardDark : Colors.white),
        sliver: SliverToBoxAdapter(
          child: VisibilityDetector(
            key: Key('${bolsappNegState.valorInternational?.symbol01}-ingreso'),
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
                                width: 50,
                                errorBuilder: (context, error, stackTrace) {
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
                              bolsappNegState.valorInternational?.symbol01 ??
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
                              bolsappNegState.valorInternational?.name01 ?? '',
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
                              const SizedBox(
                                height: 4,
                              ),
                              Text(
                                '${detalle?.dp == 0 ? '' : NumberFormatter.format(detalle?.dp)}%',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: (detalle?.dp?.isNegative ?? false)
                                      ? AppColors.estadosError01
                                      : AppColors.estadoExito,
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
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.tabsBolsapp),
                                ),
                              ),
                            ),
                          ],
                        ],
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                ],
              ),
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
          .obtenerCantAccionesInternacional()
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
                            useRootNavigator: true,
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
                          bolsappNegState.precioOrden == '') {
                        ref.read(snackbarProvider.notifier).showSnackbar(
                            'Completar todos los datos', SnackbarType.info);
                      } else {
                        if (bolsappNegState.precioOrden == 'Mercado') {
                          ref
                              .read(bolsappNegProvider2.notifier)
                              .obtenerComisionesInternacional(
                                  bolsappNegState.tipoAccion!);
                          showDialog(
                            context: context,
                            useRootNavigator: true,
                            useSafeArea: false,
                            builder: (context) {
                              return const ConfirmacionOrdenDialog2Internacional();
                            },
                          );
                        }
                        double cotizacion =
                            bolsappNegState.valorInternationalDetails!.c;

                        double precioOrden =
                            double.parse(bolsappNegState.precioOrden!);

                        if ((precioOrden >= cotizacion * 1.25 ||
                            precioOrden <= cotizacion * 0.75)) {
                          showDialog(
                            context: context,
                            useRootNavigator: true,
                            builder: (context) {
                              return const ConfirmacionOrdenDialogInternacional();
                            },
                          );
                        } else {
                          ref
                              .read(bolsappNegProvider2.notifier)
                              .obtenerComisionesInternacional(
                                  bolsappNegState.tipoAccion!);
                          showDialog(
                            context: context,
                            useRootNavigator: true,
                            useSafeArea: false,
                            builder: (context) {
                              return const ConfirmacionOrdenDialog2Internacional();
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
