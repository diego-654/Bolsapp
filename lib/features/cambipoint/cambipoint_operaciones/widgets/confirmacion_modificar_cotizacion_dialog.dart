import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/input_monto.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ConfirmacionModificarCotizacionDialog extends ConsumerWidget {
  const ConfirmacionModificarCotizacionDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final cambipointOperacionesState = ref.watch(cambipointOperacionesProvider);
    return AlertDialog(
      contentPadding:
          const EdgeInsets.only(top: 12, bottom: 52, left: 24, right: 24),
      backgroundColor:
          isDarkMode ? AppColors.greenBackgroundPopup : AppColors.green7,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: 350,
        height: 550,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () async {
                      await ref
                          .read(cambipointOperacionesProvider.notifier)
                          .setMontoMoneda1(
                              cambipointOperacionesState.montoMoneda1);
                      context.pop();
                    },
                    child: SvgPicture.asset(
                      'assets/icons/close_icon.svg',
                      width: 24,
                      height: 24,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 17),
              const Text(
                'EDITAR COTIZACIÓN',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Inter',
                  color: Colors.white,
                  height: 22 / 20,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              const Text(
                'El tipo de cambio puede variar, según la cantidad aplicada en la nueva operación.',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Inter',
                  color: AppColors.green28,
                  height: 16 / 14,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              CambioMonedaWidget(isDarkMode: isDarkMode),
              const SizedBox(height: 32),
              CustomButton(
                text: 'ACTUALIZAR OPERACIÓN',
                onTap: () async {
                  ref.read(loaderProvider.notifier).showCambipointLoader();
                  await ref
                          .read(cambipointOperacionesProvider.notifier)
                          .disconnectWebSocket();
                  if (cambipointOperacionesState.tipoCambioEditado ==
                      TipoCambio.compra) {
                    bool montoMoneda2EditadoValido = await ref
                        .read(cambipointOperacionesProvider.notifier)
                        .montoValido(
                            double.tryParse(cambipointOperacionesState
                                        .montoMoneda2Editado) ==
                                    null
                                ? '0'
                                : cambipointOperacionesState
                                    .montoMoneda2Editado,
                            double.tryParse(cambipointOperacionesState
                                        .montoMoneda1Editado) ==
                                    null
                                ? '0'
                                : cambipointOperacionesState
                                    .montoMoneda1Editado);
                    if (montoMoneda2EditadoValido) {
                      await ref
                          .read(cambipointOperacionesProvider.notifier)
                          .editarMontoMoneda2();
                      await ref
                          .read(cambipointOperacionesProvider.notifier)
                          .editarTipoCambio();
                      ref.read(cambipointCambiarProvider.notifier).startTimer();
                      context.pop();
                    }
                  } else {
                    bool montoMoneda1EditadoValido = await ref
                        .read(cambipointOperacionesProvider.notifier)
                        .montoValido(
                            double.tryParse(cambipointOperacionesState
                                        .montoMoneda1Editado) ==
                                    null
                                ? '0'
                                : cambipointOperacionesState
                                    .montoMoneda1Editado,
                            double.tryParse(cambipointOperacionesState
                                        .montoMoneda2Editado) ==
                                    null
                                ? '0'
                                : cambipointOperacionesState
                                    .montoMoneda2Editado);
                    if (montoMoneda1EditadoValido) {
                      await ref
                          .read(cambipointOperacionesProvider.notifier)
                          .editarMontoMoneda1();
                      await ref
                          .read(cambipointOperacionesProvider.notifier)
                          .editarTipoCambio();
                      ref.read(cambipointCambiarProvider.notifier).startTimer();
                      context.pop();
                    }
                  }
                  ref.read(loaderProvider.notifier).dismissCambipointLoader();
                },
                radius: 8,
                height: 58,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CambioMonedaWidget extends ConsumerStatefulWidget {
  final bool isDarkMode;
  const CambioMonedaWidget({
    super.key,
    required this.isDarkMode,
  });

  @override
  CambioMonedaWidgetState createState() => CambioMonedaWidgetState();
}

class CambioMonedaWidgetState extends ConsumerState<CambioMonedaWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );
  }

  void moverRight() {
    _controller.forward(from: 0.0);
  }

  void moveLeft() {
    _controller.reverse(from: 1.0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cambipointOperacionesState = ref.watch(cambipointOperacionesProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 318,
          height: 58,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: widget.isDarkMode
                  ? AppColors.greenBackground
                  : AppColors.green12,
              borderRadius: BorderRadius.circular(8)),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref
                        .read(cambipointOperacionesProvider.notifier)
                        .changeTipoCambioEditado(TipoCambio.compra);
                  },
                  child: Container(
                    height: double.infinity,
                    decoration: BoxDecoration(
                        color: cambipointOperacionesState.tipoCambioEditado ==
                                TipoCambio.compra
                            ? widget.isDarkMode
                                ? AppColors.green4
                                : AppColors.green1
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8)),
                    child: Center(
                      child: Text(
                        'Compra ${cambipointOperacionesState.cambioUtilizadoCompra}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                          color: cambipointOperacionesState.tipoCambioEditado ==
                                  TipoCambio.compra
                              ? widget.isDarkMode
                                  ? Colors.white
                                  : AppColors.green7
                              : widget.isDarkMode
                                  ? AppColors.green8
                                  : Colors.white,
                          height: 18 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref
                        .read(cambipointOperacionesProvider.notifier)
                        .changeTipoCambioEditado(TipoCambio.venta);
                  },
                  child: Container(
                    height: double.infinity,
                    decoration: BoxDecoration(
                        color: cambipointOperacionesState.tipoCambioEditado ==
                                TipoCambio.venta
                            ? widget.isDarkMode
                                ? AppColors.green4
                                : AppColors.green1
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8)),
                    child: Center(
                      child: Text(
                        'Venta ${cambipointOperacionesState.cambioUtilizadoVenta}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                          color: cambipointOperacionesState.tipoCambioEditado ==
                                  TipoCambio.venta
                              ? widget.isDarkMode
                                  ? Colors.white
                                  : AppColors.green7
                              : widget.isDarkMode
                                  ? AppColors.green8
                                  : Colors.white,
                          height: 18 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 22),
        Stack(
          children: [
            Column(
              verticalDirection: cambipointOperacionesState.tipoCambioEditado ==
                      TipoCambio.compra
                  ? VerticalDirection.up
                  : VerticalDirection.down,
              children: [
                CambioContainer(
                  tipoCambioEditado: 'PEN',
                  monto: cambipointOperacionesState.montoMoneda1Editado,
                  accionText: cambipointOperacionesState.tipoCambioEditado ==
                          TipoCambio.venta
                      ? 'Envía'
                      : 'Recibe',
                  onChangedMonto: (value) {
                    ref
                        .read(cambipointOperacionesProvider.notifier)
                        .setMontoMoneda1Editado(value);
                  },
                ),
                const SizedBox(height: 16),
                CambioContainer(
                  tipoCambioEditado: 'USD',
                  monto: cambipointOperacionesState.montoMoneda2Editado,
                  accionText: cambipointOperacionesState.tipoCambioEditado ==
                          TipoCambio.compra
                      ? 'Envía'
                      : 'Recibe',
                  onChangedMonto: (value) {
                    ref
                        .read(cambipointOperacionesProvider.notifier)
                        .setMontoMoneda2Editado(value);
                  },
                ),
              ],
            ),
            Positioned(
              top: 55,
              left: 105,
              child: GestureDetector(
                onTap: () {
                  final nuevoTipoCambio =
                      cambipointOperacionesState.tipoCambioEditado ==
                              TipoCambio.compra
                          ? TipoCambio.venta
                          : TipoCambio.compra;
                  setState(() {
                    ref
                        .read(cambipointOperacionesProvider.notifier)
                        .changeTipoCambioEditado(nuevoTipoCambio);
                  });
                  if (cambipointOperacionesState.tipoCambioEditado ==
                      TipoCambio.compra) {
                    moverRight();
                  } else {
                    moveLeft();
                  }
                },
                child: Container(
                  width: 54,
                  height: 54,
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: AppColors.greenBackground.withOpacity(0.5),
                  ),
                  child: Container(
                    width: 36,
                    height: 36,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: AppColors.green2,
                    ),
                    child: RotationTransition(
                      turns: _controller,
                      child: SvgPicture.asset(
                        'assets/icons/refresh-ccw-05.svg',
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}

class CambioContainer extends StatelessWidget {
  final String tipoCambioEditado;
  final String monto;
  final Function(String value) onChangedMonto;
  final String accionText;
  const CambioContainer({
    super.key,
    required this.tipoCambioEditado,
    required this.monto,
    required this.accionText,
    required this.onChangedMonto,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 318,
      height: 74,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.white,
        ),
        color: Colors.transparent,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                accionText,
                style: const TextStyle(
                  color: AppColors.green8,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                  height: 18 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  SvgPicture.asset(
                    tipoCambioEditado == 'PEN'
                        ? 'assets/icons/peru.svg'
                        : 'assets/icons/usa.svg',
                    width: 24,
                    height: 24,
                  ),
                  const SizedBox(width: 9),
                  Text(
                    tipoCambioEditado,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                      height: 20 / 18,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            children: [
              const Spacer(),
              InputMonto(
                width: 140,
                monto: monto,
                onChangedMonto: onChangedMonto,
              ),
            ],
          )
        ],
      ),
    );
  }
}
