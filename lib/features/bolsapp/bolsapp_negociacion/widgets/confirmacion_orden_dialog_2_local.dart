import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/services/snackbar_service.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:visibility_detector/visibility_detector.dart';

class ConfirmacionOrdenDialog2Local extends ConsumerStatefulWidget {
  const ConfirmacionOrdenDialog2Local({super.key});

  @override
  ConfirmacionOrdenDialog2LocalState createState() =>
      ConfirmacionOrdenDialog2LocalState();
}

class ConfirmacionOrdenDialog2LocalState
    extends ConsumerState<ConfirmacionOrdenDialog2Local> {
  Timer? _timer;
  int? valorInversion;

  @override
  void initState() {
    super.initState();
    valorInversion = -10;
    Future.microtask(() async {
      await ref.read(loaderProvider.notifier).showLoader();
      await obtenerValor();
      await obtenerCartera();
      await obtenerComisiones();
      await Future.delayed(const Duration(seconds: 1), () async {
        await ref.read(loaderProvider.notifier).dismissLoader();
      });
    });
  }

  autoUpdate() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      obtenerValor();
      obtenerCartera();
      obtenerComisiones();
    });
  }

  obtenerValor() async {
    await ref.read(bolsappNegProvider2.notifier).getIndicadoresValorCorebit();
  }

  obtenerCartera() async {
    await ref.read(bolsappNegProvider2.notifier).obtenerCantAccionesLocal();
  }

  obtenerComisiones() async {
    await ref.read(bolsappNegProvider2.notifier).obtenerComisionesLocal();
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
        key: const Key('popup-confirmacion-local'),
        onVisibilityChanged: (VisibilityInfo info) {
          if (info.visibleFraction > 0) {
            autoUpdate();
            // print(
            // "El widget es visible confirmacion: ${info.visibleFraction * 100}%");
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
                                          '${bolsappNegState.indicadorValorCorebit?.valor}',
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
                                'Precio: ${bolsappNegState.indicadorValorCorebit?.moneda ?? ''} ${bolsappNegState.precioOrden == 'Mercado' || bolsappNegState.precioOrden == '0.0' ? NumberFormatter.format(bolsappNegState.indicadorValorCorebit?.valor1) : NumberFormatter.format(double.parse(bolsappNegState.precioOrden ?? '0'))}',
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
                                'Comisiones: ${bolsappNegState.indicadorValorCorebit?.moneda ?? ''} ${NumberFormatter.format(bolsappNegState.comisiones)}',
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
                                          '${bolsappNegState.indicadorValorCorebit?.moneda ?? ''} ${NumberFormatter.format(bolsappNegState.valorInversion)}',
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
                                              .enviarOrdenBVLLocal(
                                                  moneda: bolsappNegState
                                                              .valorBuscadoLocal ==
                                                          ''
                                                      ? bolsappNegState
                                                                  .valorCorebit
                                                                  ?.moneda ==
                                                              'US\$'
                                                          ? 'USD'
                                                          : 'PEN'
                                                      : bolsappNegState
                                                                  .valorCorebit
                                                                  ?.moneda ==
                                                              'S'
                                                          ? 'PEN'
                                                          : 'USD');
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
