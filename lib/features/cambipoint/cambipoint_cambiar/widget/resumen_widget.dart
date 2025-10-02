import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/cambio_row_widget.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/confirmacion_editar_cotizacion_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/widgets/confirmacion_modificar_cotizacion_dialog.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ResumenWidget extends ConsumerStatefulWidget {
  const ResumenWidget({
    super.key,
    required this.isDarkMode,
    required this.tipoCambio,
    required this.montoMoneda1,
    required this.montoMoneda2,
    required this.cambioUtilizado,
    this.estaModificando = false,
  });

  final bool isDarkMode;
  final TipoCambio tipoCambio;
  final double montoMoneda1;
  final double montoMoneda2;
  final String cambioUtilizado;
  final bool estaModificando;

  @override
  ResumenWidgetState createState() => ResumenWidgetState();
}

class ResumenWidgetState extends ConsumerState<ResumenWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final cambipointCambiarState = ref.watch(cambipointCambiarProvider);
    final cambipointOperacionesState = ref.watch(cambipointOperacionesProvider);
    return Container(
      width: 366,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.green5,
        ),
        color: widget.isDarkMode ? AppColors.greenBackground : AppColors.green7,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Resumen',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Inter',
                  color: AppColors.green2,
                  height: 18 / 16,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              CustomButton(
                text: 'Editar',
                width: 102,
                height: 32,
                onTap: () async {
                  ref.read(loaderProvider.notifier).showCambipointLoader();
                  if (widget.estaModificando) {
                    await ref
                        .read(cambipointOperacionesProvider.notifier)
                        .setMontoMoneda2Editado(
                            cambipointOperacionesState.montoMoneda2);
                    await ref
                        .read(cambipointOperacionesProvider.notifier)
                        .setMontoMoneda1Editado(
                            cambipointOperacionesState.montoMoneda1);
                    await ref
                        .read(cambipointOperacionesProvider.notifier)
                        .changeTipoCambioEditado(
                            cambipointOperacionesState.tipoCambio);
                  } else {
                    await ref
                        .read(cambipointCambiarProvider.notifier)
                        .setMontoMoneda2Editado(
                            cambipointCambiarState.montoMoneda2);
                    await ref
                        .read(cambipointCambiarProvider.notifier)
                        .setMontoMoneda1Editado(
                            cambipointCambiarState.montoMoneda1);
                    await ref
                        .read(cambipointCambiarProvider.notifier)
                        .changeTipoCambioEditado(
                            cambipointCambiarState.tipoCambio);
                  }
                  ref.read(loaderProvider.notifier).dismissCambipointLoader();

                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) {
                      return widget.estaModificando
                          ? const ConfirmacionModificarCotizacionDialog()
                          : const ConfirmacionEditarCotizacionDialog();
                    },
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(color: isDarkMode ? AppColors.green5 : AppColors.green8),
          const SizedBox(height: 16),
          CambioRow(
            tipoCambio: widget.tipoCambio == TipoCambio.venta ? 'PEN' : 'USD',
            monto: widget.tipoCambio == TipoCambio.venta
                ? widget.montoMoneda1
                : widget.montoMoneda2,
            accionText: 'Envías',
          ),
          const SizedBox(height: 16),
          CambioRow(
            tipoCambio: widget.tipoCambio == TipoCambio.compra ? 'PEN' : 'USD',
            monto: widget.tipoCambio == TipoCambio.compra
                ? widget.montoMoneda1
                : widget.montoMoneda2,
            accionText: 'Recibes',
          ),
          const SizedBox(height: 16),
          Divider(color: isDarkMode ? AppColors.green5 : AppColors.green8),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Cambio utilizado:',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      height: 18 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    widget.cambioUtilizado,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      height: 18 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  )
                ],
              ),
              Container(
                width: 123,
                height: 46,
                padding:
                    const EdgeInsets.symmetric(vertical: 4, horizontal: 11),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: AppColors.greenBackgroundPopup),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/clock-stopwatch.svg',
                      width: 26,
                      height: 26,
                      colorFilter: ColorFilter.mode(
                        isDarkMode ? AppColors.green14 : AppColors.green2,
                        BlendMode.srcIn,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Válido por:',
                          style: TextStyle(
                            color: isDarkMode
                                ? AppColors.green14
                                : AppColors.green2,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Inter',
                            height: 16 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        Text(
                          cambipointCambiarState.cotizacionTime,
                          style: TextStyle(
                            color: isDarkMode
                                ? AppColors.green14
                                : AppColors.green2,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                            height: 22 / 20,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
