import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/app_bar_cambipoint.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/confirmacion_salir_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/resumen_widget.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/select_cuenta_origen_card.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/stepper_widget.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointCuentaOrigenScreen extends ConsumerStatefulWidget {
  const CambipointCuentaOrigenScreen({super.key});

  @override
  CambipointCuentaOrigenScreenState createState() =>
      CambipointCuentaOrigenScreenState();
}

class CambipointCuentaOrigenScreenState
    extends ConsumerState<CambipointCuentaOrigenScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(cambipointCambiarProvider.notifier).startTimer();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final cambipointCambiarState = ref.watch(cambipointCambiarProvider);
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        // showDialog(
        //   context: context,
        //   barrierDismissible: false,
        //   builder: (context) => const ConfirmacionSalirDialog(),
        // );
      },
      child: Scaffold(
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
                    currentStep: 2,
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
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) =>
                                const ConfirmacionSalirDialog(),
                          );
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
                        '2. CUENTA DE ORIGEN',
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
                                  .cuentaBancariaOrigenSeleccionada ==
                              null &&
                          cambipointCambiarState
                                  .cuentaCorilOrigenSeleccionada ==
                              null
                      ? Text(
                          'Agrega tu cuenta de origen',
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
                              'Cuenta de origen en ${cambipointCambiarState.tipoCambio == TipoCambio.venta ? 'soles' : 'dólares'}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Inter',
                                color: isDarkMode
                                    ? Colors.white
                                    : AppColors.greenBackground2,
                                height: 18 / 16,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                              ),
                            ),
                            GestureDetector(
                              onTap: () async {
                                ref
                                    .read(loaderProvider.notifier)
                                    .showCambipointLoader();
                                await ref
                                    .read(cambipointCambiarProvider.notifier)
                                    .getCuentasCorilOrigen();
                                ref
                                    .read(loaderProvider.notifier)
                                    .dismissCambipointLoader();
                                routerMobile
                                    .push('/cambipoint-selector-origen');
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
                      if (cambipointCambiarState
                                  .cuentaCorilOrigenSeleccionada ==
                              null &&
                          cambipointCambiarState
                                  .cuentaBancariaOrigenSeleccionada ==
                              null) {
                        ref
                            .read(loaderProvider.notifier)
                            .showCambipointLoader();
                        await ref
                            .read(cambipointCambiarProvider.notifier)
                            .getCuentasCorilOrigen();
                        ref
                            .read(loaderProvider.notifier)
                            .dismissCambipointLoader();
                        routerMobile.push('/cambipoint-selector-origen');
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
                                              .cuentaCorilOrigenSeleccionada ==
                                          null &&
                                      cambipointCambiarState
                                              .cuentaBancariaOrigenSeleccionada ==
                                          null
                                  ? AppColors.green1
                                  : Colors.transparent
                              : cambipointCambiarState
                                              .cuentaCorilOrigenSeleccionada ==
                                          null &&
                                      cambipointCambiarState
                                              .cuentaBancariaOrigenSeleccionada ==
                                          null
                                  ? AppColors.green10
                                  : AppColors.green4,
                        ),
                        color: isDarkMode
                            ? cambipointCambiarState
                                            .cuentaCorilOrigenSeleccionada ==
                                        null &&
                                    cambipointCambiarState
                                            .cuentaBancariaOrigenSeleccionada ==
                                        null
                                ? AppColors.greenBackground
                                : AppColors.green3
                            : Colors.white,
                      ),
                      child: SelectCuentaOrigenCard(
                        isDarkMode: isDarkMode,
                        cuentaBancariaOrigenSeleccionada: cambipointCambiarState
                            .cuentaBancariaOrigenSeleccionada,
                        cuentaCorilOrigenSeleccionada: cambipointCambiarState
                            .cuentaCorilOrigenSeleccionada,
                        tipoCambio: cambipointCambiarState.tipoCambio ==
                                TipoCambio.venta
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
                        cambipointCambiarState.cuentaCorilOrigenSeleccionada !=
                                null ||
                            cambipointCambiarState
                                    .cuentaBancariaOrigenSeleccionada !=
                                null,
                    onTap: () async {
                      routerMobile
                          .push('/cambipoint-cotizacion/cuenta-destino');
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
      ),
    );
  }
}
