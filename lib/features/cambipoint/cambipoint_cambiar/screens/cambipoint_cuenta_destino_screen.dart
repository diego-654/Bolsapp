import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/app_bar_cambipoint.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/confirmacion_comprobante_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/confirmacion_salir_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/resumen_widget.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/select_cuenta_destino_card.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/stepper_widget.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointCuentaDestinoScreen extends ConsumerStatefulWidget {
  const CambipointCuentaDestinoScreen({super.key});

  @override
  CambipointCuentaDestinoScreenState createState() =>
      CambipointCuentaDestinoScreenState();
}

class CambipointCuentaDestinoScreenState
    extends ConsumerState<CambipointCuentaDestinoScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final cambipointCambiarState = ref.watch(cambipointCambiarProvider);
    return Scaffold(
      appBar: const AppBarCambipoint(),
      body: Container(
        color: isDarkMode ? AppColors.greenBackground : Colors.white,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(left: 31, right: 30, top: 32),
              sliver: SliverToBoxAdapter(
                child: StepperWidget(
                  isDarkMode: isDarkMode,
                  currentStep: 3,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 28, bottom: 28, left: 23),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.pop();
                      },
                      child: Container(
                        width: 32,
                        height: 32,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: isDarkMode
                              ? AppColors.greenBackgroundPopup
                              : AppColors.green13,
                        ),
                        child: SvgPicture.asset(
                          'assets/icons/arrow_left.svg',
                          width: 8,
                          height: 16,
                          colorFilter: ColorFilter.mode(
                            isDarkMode ? AppColors.green9 : AppColors.green7,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 38),
                    Text(
                      '3. CUENTA DE DESTINO',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Inter',
                        color: isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 24 / 20,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverToBoxAdapter(
                child: ResumenWidget(
                  isDarkMode: isDarkMode,
                  tipoCambio: cambipointCambiarState.tipoCambio,
                  montoMoneda1: double.parse(cambipointCambiarState.montoMoneda1),
                  montoMoneda2: double.parse(cambipointCambiarState.montoMoneda2),
                  cambioUtilizado:
                      cambipointCambiarState.tipoCambio == TipoCambio.compra
                          ? cambipointCambiarState.cambioUtilizadoCompra
                          : cambipointCambiarState.cambioUtilizadoVenta,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(
                  top: 24, bottom: 16, left: 24, right: 24),
              sliver: SliverToBoxAdapter(
                child: cambipointCambiarState
                                .cuentaBancariaDestinoSeleccionada ==
                            null &&
                        cambipointCambiarState.cuentaCorilDestinoSeleccionada ==
                            null
                    ? Text(
                        'Agrega tu cuenta de destino',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                          color: isDarkMode
                              ? Colors.white
                              : AppColors.greenBackground2,
                          height: 20 / 18,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Cuenta de destino en ${cambipointCambiarState.tipoCambio == TipoCambio.compra ? 'soles' : 'dólares'}',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.greenBackground2,
                              height: 18 / 16,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              ref
                                  .read(loaderProvider.notifier)
                                  .showCambipointLoader();
                              await ref
                                  .read(cambipointCambiarProvider.notifier)
                                  .getCuentasCorilDestino();
                              ref
                                  .read(loaderProvider.notifier)
                                  .dismissCambipointLoader();
                              routerMobile.push('/cambipoint-selector-destino');
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: isDarkMode
                                        ? AppColors.green2
                                        : AppColors.green10,
                                  ),
                                ),
                              ),
                              child: Text(
                                'Cambiar',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Inter',
                                  color: isDarkMode
                                      ? AppColors.green2
                                      : AppColors.green10,
                                  height: 18 / 16,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverToBoxAdapter(
                child: GestureDetector(
                  onTap: () async {
                    if (cambipointCambiarState.cuentaCorilDestinoSeleccionada ==
                            null &&
                        cambipointCambiarState
                                .cuentaBancariaDestinoSeleccionada ==
                            null) {
                      ref.read(loaderProvider.notifier).showCambipointLoader();
                      await ref
                          .read(cambipointCambiarProvider.notifier)
                          .getCuentasCorilDestino();
                      ref
                          .read(loaderProvider.notifier)
                          .dismissCambipointLoader();
                      routerMobile.push('/cambipoint-selector-destino');
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 23),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isDarkMode
                            ? cambipointCambiarState
                                            .cuentaCorilDestinoSeleccionada ==
                                        null &&
                                    cambipointCambiarState
                                            .cuentaBancariaDestinoSeleccionada ==
                                        null
                                ? AppColors.green1
                                : Colors.transparent
                            : cambipointCambiarState
                                            .cuentaCorilDestinoSeleccionada ==
                                        null &&
                                    cambipointCambiarState
                                            .cuentaBancariaDestinoSeleccionada ==
                                        null
                                ? AppColors.green10
                                : AppColors.green4,
                      ),
                      color: isDarkMode
                          ? cambipointCambiarState
                                          .cuentaCorilDestinoSeleccionada ==
                                      null &&
                                  cambipointCambiarState
                                          .cuentaBancariaDestinoSeleccionada ==
                                      null
                              ? AppColors.greenBackground
                              : AppColors.green3
                          : Colors.white,
                    ),
                    child: SelectCuentaDestinoCard(
                      isDarkMode: isDarkMode,
                      cuentaBancariaDestinoSeleccionada: cambipointCambiarState
                          .cuentaBancariaDestinoSeleccionada,
                      cuentaCorilDestinoSeleccionada:
                          cambipointCambiarState.cuentaCorilDestinoSeleccionada,
                      tipoCambio:
                          cambipointCambiarState.tipoCambio == TipoCambio.compra
                              ? 'soles'
                              : 'dólares',
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(left: 24, top: 38, right: 24),
              sliver: SliverToBoxAdapter(
                child: CustomButton(
                  text: 'CONTINUAR',
                  isEnabled:
                      cambipointCambiarState.cuentaCorilDestinoSeleccionada !=
                              null ||
                          cambipointCambiarState
                                  .cuentaBancariaDestinoSeleccionada !=
                              null,
                  onTap: () async {
                    if (cambipointCambiarState.cuentaCorilOrigenSeleccionada !=
                        null) {
                      routerMobile
                          .push('/cambipoint-cotizacion/confirmar-operacion');
                    } else {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) {
                          return const ConfirmacionComprobanteDialog();
                        },
                      );
                    }
                  },
                  radius: 8,
                  height: 58,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              sliver: SliverToBoxAdapter(
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) => const ConfirmacionSalirDialog(),
                      );
                    },
                    child: Text(
                      'Salir de operación',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                        color: isDarkMode
                            ? AppColors.green8
                            : AppColors.greenBackground2,
                        height: 18 / 16,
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
    );
  }
}
