import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/app_bar_cambipoint.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/confirmacion_comprobante_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/confirmacion_salir_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/contenedor_borde_punteado.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/resumen_widget.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/select_cuenta_destino_card.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/select_cuenta_origen_card.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/stepper_widget.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointConfirmacionScreen extends ConsumerStatefulWidget {
  const CambipointConfirmacionScreen({super.key});

  @override
  CambipointConfirmacionScreenState createState() =>
      CambipointConfirmacionScreenState();
}

class CambipointConfirmacionScreenState
    extends ConsumerState<CambipointConfirmacionScreen> {
  @override
  void initState() {
    super.initState();
  }

  Future<void> uploadComprobante() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      Uint8List imageBytes = await image.readAsBytes();
      // Extraer el nombre del archivo usando String
      String pathSegments = image.path.split('/').last;
      await ref.read(cambipointCambiarProvider.notifier).subirComprobante(
            imageBytes,
            pathSegments,
          );
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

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
                  currentStep: 4,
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
                    const SizedBox(width: 14),
                    Text(
                      '4. CONFIRMAR OPERACIÓN',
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
                child: Row(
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
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        ref
                            .read(cambipointCambiarProvider.notifier)
                            .getCuentasCorilOrigen()
                            .then((_) {
                          routerMobile.push('/cambipoint-selector-origen');
                        });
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
                            leadingDistribution: TextLeadingDistribution.even,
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
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 23),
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
                    cuentaBancariaOrigenSeleccionada:
                        cambipointCambiarState.cuentaBancariaOrigenSeleccionada,
                    cuentaCorilOrigenSeleccionada:
                        cambipointCambiarState.cuentaCorilOrigenSeleccionada,
                    tipoCambio:
                        cambipointCambiarState.tipoCambio == TipoCambio.venta
                            ? 'soles'
                            : 'dólares',
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(
                  top: 24, bottom: 16, left: 24, right: 24),
              sliver: SliverToBoxAdapter(
                child: Row(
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
                      onTap: () {
                        ref
                            .read(cambipointCambiarProvider.notifier)
                            .getCuentasCorilDestino()
                            .then((_) {
                          routerMobile.push('/cambipoint-selector-destino');
                        });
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
                            leadingDistribution: TextLeadingDistribution.even,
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
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 23),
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
                        cambipointCambiarState.tipoCambio == TipoCambio.venta
                            ? 'soles'
                            : 'dólares',
                  ),
                ),
              ),
            ),
            if (cambipointCambiarState.cuentaBancariaOrigenSeleccionada != null)
              SliverPadding(
                padding: const EdgeInsets.only(top: 24, left: 24, right: 24),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    'Sube el comprobante de pago',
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
                  ),
                ),
              ),
            if (cambipointCambiarState.cuentaBancariaOrigenSeleccionada != null)
              SliverPadding(
                padding: const EdgeInsets.only(top: 24, left: 24, right: 24),
                sliver: SliverToBoxAdapter(
                  child: Container(
                    height: 96,
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? AppColors.greenBackground
                          : AppColors.green15,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: CustomPaint(
                        painter: ContenedorBordePunteado(
                          color:
                              isDarkMode ? AppColors.green1 : AppColors.green10,
                          strokeWidth: 1,
                          radius: 4,
                        ),
                        child: cambipointCambiarState.comprobante == null
                            ? GestureDetector(
                                onTap: () async {
                                  await uploadComprobante();
                                },
                                child: Row(
                                  children: [
                                    const SizedBox(width: 16),
                                    SvgPicture.asset(
                                      'assets/icons/paperclip.svg',
                                      width: 32,
                                      height: 32,
                                      colorFilter: ColorFilter.mode(
                                        isDarkMode
                                            ? AppColors.green5
                                            : AppColors.greenBackground2,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Flexible(
                                      child: Text(
                                        'Sube el comprobante de pago',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Inter',
                                          color: isDarkMode
                                              ? AppColors.green5
                                              : AppColors.greenBackground2,
                                          height: 20 / 18,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 43),
                                  ],
                                ),
                              )
                            : Row(
                                children: [
                                  const SizedBox(width: 16),
                                  SvgPicture.asset(
                                    'assets/icons/paperclip.svg',
                                    width: 32,
                                    height: 32,
                                    colorFilter: ColorFilter.mode(
                                      isDarkMode
                                          ? AppColors.green5
                                          : AppColors.green4,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Archivo adjuntado',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Inter',
                                          color: isDarkMode
                                              ? AppColors.green5
                                              : AppColors.green4,
                                          height: 16 / 14,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                      const SizedBox(height: 11),
                                      Text(
                                        cambipointCambiarState.comprobanteName,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Inter',
                                          color: isDarkMode
                                              ? Colors.white
                                              : AppColors.greenBackground2,
                                          height: 20 / 18,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        ref
                                            .read(cambipointCambiarProvider
                                                .notifier)
                                            .eliminarComprobante();
                                      });
                                    },
                                    child: SvgPicture.asset(
                                      'assets/icons/close_icon.svg',
                                      width: 32,
                                      height: 32,
                                      colorFilter: const ColorFilter.mode(
                                        AppColors.rojo,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 24),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            SliverPadding(
              padding: const EdgeInsets.only(left: 24, top: 38, right: 24),
              sliver: SliverToBoxAdapter(
                child: CustomButton(
                  text: 'CONFIRMAR',
                  isEnabled: cambipointCambiarState
                              .cuentaCorilOrigenSeleccionada !=
                          null ||
                      cambipointCambiarState.cuentaBancariaOrigenSeleccionada !=
                          null,
                  onTap: () async {
                    if (cambipointCambiarState
                                .cuentaBancariaOrigenSeleccionada !=
                            null &&
                        cambipointCambiarState.comprobante == null) {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) =>
                            const ConfirmacionComprobanteDialog(),
                      );
                    } else {
                      ref
                          .read(cambipointCambiarProvider.notifier)
                          .addOperacion()
                          .then((_) {
                        ref
                            .read(cambipointCambiarProvider.notifier)
                            .changeOperacionEnProceso(false);
                      }).then((_) {
                        routerMobile
                            .go('/cambipoint-cotizacion/exito-operacion');
                      });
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
                        builder: (context) => const ConfirmacionSalirDialog(
                          estaModificando: true,
                        ),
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
