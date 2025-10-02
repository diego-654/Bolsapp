import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/listado_valores_internacional_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_international_deetail_provider.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/services/snackbar_service.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:visibility_detector/visibility_detector.dart';

class ConfirmacionOrdenDialog2Internacional extends ConsumerStatefulWidget {
  const ConfirmacionOrdenDialog2Internacional({super.key});

  @override
  ConfirmacionOrdenDialog2InternacionalState createState() =>
      ConfirmacionOrdenDialog2InternacionalState();
}

class ConfirmacionOrdenDialog2InternacionalState
    extends ConsumerState<ConfirmacionOrdenDialog2Internacional> {
  ValorInternacionalDetails? detalle;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await ref.read(loaderProvider.notifier).showLoader();
      await obtenerDetalle();
      await obtenerCartera();
      await obtenerComisiones();
      await Future.delayed(const Duration(seconds: 1), () async {
        await ref.read(loaderProvider.notifier).dismissLoader();
      });
    });
  }

  autoUpdate() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      obtenerDetalle();
      obtenerCartera();
      obtenerComisiones();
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
    // 'Nuevo valor: ${bolsappNegState.valorInternational?.symbol01} - ingreso');
  }

  obtenerCartera() async {
    await ref
        .read(bolsappNegProvider2.notifier)
        .obtenerCantAccionesInternacional();
  }

  obtenerComisiones() async {
    final bolsappNegState = ref.read(bolsappNegProvider2);
    await ref
        .read(bolsappNegProvider2.notifier)
        .obtenerComisionesInternacional(bolsappNegState.tipoAccion!);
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
        text: bolsappNegState.tipoAccion == TipoAccion.comprar
            ? 'Orden de compra'
            : 'Orden de venta',
        onBack: () {
          context.pop();
        },
      ),
      body: VisibilityDetector(
        key: const Key('popup-confirmacion-inter'),
        onVisibilityChanged: (VisibilityInfo info) {
          if (info.visibleFraction > 0) {
            autoUpdate();
            // print("El widget es visible confirmacion: ${info.visibleFraction * 100}%");
          } else {
            // print("El widget no es visible");
            stopTimer();
          }
        },
        child: Container(
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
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
                child: Container(
                  padding: const EdgeInsets.only(
                      left: 20, right: 20, top: 48, bottom: 40),
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/confirmacion_orden.svg',
                        height: 159,
                        width: 170,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 14),
                          child: Column(
                            children: [
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'Estas por realizar una ',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                        height: 19.2 / 16,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                    TextSpan(
                                      text: bolsappNegState.tipoAccion ==
                                              TipoAccion.comprar
                                          ? 'compra'
                                          : 'venta',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: bolsappNegState.tipoAccion ==
                                                TipoAccion.comprar
                                            ? AppColors.greenConfirmacionOrden
                                            : AppColors.redConfirmacionOrden,
                                        height: 19.2 / 16,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 18,
                              ),
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'Valor: ',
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
                                    TextSpan(
                                      text:
                                          '${bolsappNegState.valorInternational?.symbol01}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                        height: 19.2 / 16,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                'Cantidad: ${bolsappNegState.cantidadOrden} acciones',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 19.2 / 16,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              Text(
                                'Precio: \$ ${bolsappNegState.precioOrden == 'Mercado' || bolsappNegState.precioOrden == '-1.0' ? NumberFormatter.format(detalle?.c) : NumberFormatter.format(double.parse(bolsappNegState.precioOrden ?? '0'))}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 19.2 / 16,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              Text(
                                'Comisiones: \$ ${NumberFormatter.format(bolsappNegState.comisiones)}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 19.2 / 16,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'Valor de inversion: ',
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
                                    TextSpan(
                                      text:
                                          '\$ ${NumberFormatter.format(bolsappNegState.valorInversion)}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                        height: 19.2 / 16,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 18,
                              ),
                              Text(
                                '¿Desea Continuar?',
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
                                height: 20,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ButtonSession(
                                      width:
                                          MediaQuery.of(context).size.width / 3,
                                      height: 44,
                                      textButton: 'No, regresar',
                                      colorBackground:
                                          AppColors.greyConfirmacionOrden,
                                      fontSize: 16,
                                      functionButton: () {
                                        context.pop();
                                      }),
                                  const SizedBox(
                                    width: 14,
                                  ),
                                  ButtonSession(
                                      width:
                                          MediaQuery.of(context).size.width / 3,
                                      height: 44,
                                      colorBackground:
                                          AppColors.greenConfirmacionOrden,
                                      fontSize: 16,
                                      textButton: 'Sí, continuar',
                                      functionButton: () {
                                        if (bolsappNegState.valorInversion! <
                                            0) {
                                          SnackbarService.showSnackbar(
                                              context: context,
                                              message:
                                                  'El valor inversión no debe ser negativo');
                                        } else {
                                          ref
                                              .read(
                                                  bolsappNegProvider2.notifier)
                                              .enviarOrdenBVLInternacional(
                                                  moneda: 'USD');
                                        }
                                      })
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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
