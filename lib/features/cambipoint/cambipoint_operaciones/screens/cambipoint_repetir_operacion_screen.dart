import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/confirmacion_comprobante_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/confirmacion_salir_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/contenedor_borde_punteado.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/resumen_widget.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/select_cuenta_destino_card.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/select_cuenta_origen_card.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointRepetirOperacionScreen extends ConsumerStatefulWidget {
  const CambipointRepetirOperacionScreen({super.key});

  @override
  CambipointRepetirOperacionScreenState createState() =>
      CambipointRepetirOperacionScreenState();
}

class CambipointRepetirOperacionScreenState
    extends ConsumerState<CambipointRepetirOperacionScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(cambipointCambiarProvider.notifier).changeEstaModificando(true);
      ref.read(cambipointCambiarProvider.notifier).startTimer();
    });
  }

  Future<void> uploadComprobante() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      Uint8List imageBytes = await image.readAsBytes();
      // Extraer el nombre del archivo usando String
      String pathSegments = image.path.split('/').last;
      await ref.read(cambipointOperacionesProvider.notifier).subirComprobante(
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
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final cambipointOperacionesState = ref.watch(cambipointOperacionesProvider);
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) {
              return const ConfirmacionSalirDialog(
                estaModificando: true,
              );
            });
      },
      child: Scaffold(
        appBar: CustomCambipointAppBar(
          onBack: () async {
            showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) {
                  return const ConfirmacionSalirDialog(
                    estaModificando: true,
                  );
                });
          },
          text: 'Resumen de la operación',
        ),
        body: Container(
          color: isDarkMode ? AppColors.greenBackground : Colors.white,
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                sliver: SliverToBoxAdapter(
                  child: Center(
                    child: Text(
                      'Datos de operación',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Inter',
                        color: isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 22 / 20,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                sliver: SliverToBoxAdapter(
                  child: ResumenWidget(
                    isDarkMode: isDarkMode,
                    tipoCambio: cambipointOperacionesState.tipoCambio,
                    montoMoneda1: double.parse(cambipointOperacionesState.montoMoneda1),
                    montoMoneda2: double.parse(cambipointOperacionesState.montoMoneda2),
                    cambioUtilizado: cambipointOperacionesState.tipoCambio ==
                            TipoCambio.compra
                        ? cambipointOperacionesState.cambioUtilizadoCompra
                        : cambipointOperacionesState.cambioUtilizadoVenta,
                    estaModificando: true,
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
                        'Cuenta de origen en ${cambipointOperacionesState.tipoCambio == TipoCambio.venta ? 'soles' : 'dólares'}',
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
                          await ref
                              .read(cambipointOperacionesProvider.notifier)
                              .getCuentasCorilOrigen(cambipointOperacionesState
                                  .operacionSeleccionada!);

                          routerMobile
                              .push('/cambipoint-editar-selector-origen');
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
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 23),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isDarkMode
                            ? cambipointOperacionesState
                                            .cuentaCorilOrigenSeleccionada ==
                                        null &&
                                    cambipointOperacionesState
                                            .cuentaBancariaOrigenSeleccionada ==
                                        null
                                ? AppColors.green1
                                : Colors.transparent
                            : cambipointOperacionesState
                                            .cuentaCorilOrigenSeleccionada ==
                                        null &&
                                    cambipointOperacionesState
                                            .cuentaBancariaOrigenSeleccionada ==
                                        null
                                ? AppColors.green10
                                : AppColors.green4,
                      ),
                      color: isDarkMode
                          ? cambipointOperacionesState
                                          .cuentaCorilOrigenSeleccionada ==
                                      null &&
                                  cambipointOperacionesState
                                          .cuentaBancariaOrigenSeleccionada ==
                                      null
                              ? AppColors.greenBackground
                              : AppColors.green3
                          : Colors.white,
                    ),
                    child: SelectCuentaOrigenCard(
                      isDarkMode: isDarkMode,
                      cuentaBancariaOrigenSeleccionada:
                          cambipointOperacionesState
                              .cuentaBancariaOrigenSeleccionada,
                      cuentaCorilOrigenSeleccionada: cambipointOperacionesState
                          .cuentaCorilOrigenSeleccionada,
                      tipoCambio: cambipointOperacionesState.tipoCambio ==
                              TipoCambio.venta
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
                        'Cuenta de destino en ${cambipointOperacionesState.tipoCambio == TipoCambio.compra ? 'soles' : 'dólares'}',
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
                          await ref
                              .read(cambipointOperacionesProvider.notifier)
                              .getCuentasCorilDestino(cambipointOperacionesState
                                  .operacionSeleccionada!);
                          routerMobile
                              .push('/cambipoint-editar-selector-destino');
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
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 23),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isDarkMode
                            ? cambipointOperacionesState
                                            .cuentaCorilDestinoSeleccionada ==
                                        null &&
                                    cambipointOperacionesState
                                            .cuentaBancariaDestinoSeleccionada ==
                                        null
                                ? AppColors.green1
                                : Colors.transparent
                            : cambipointOperacionesState
                                            .cuentaCorilDestinoSeleccionada ==
                                        null &&
                                    cambipointOperacionesState
                                            .cuentaBancariaDestinoSeleccionada ==
                                        null
                                ? AppColors.green10
                                : AppColors.green4,
                      ),
                      color: isDarkMode
                          ? cambipointOperacionesState
                                          .cuentaCorilDestinoSeleccionada ==
                                      null &&
                                  cambipointOperacionesState
                                          .cuentaBancariaDestinoSeleccionada ==
                                      null
                              ? AppColors.greenBackground
                              : AppColors.green3
                          : Colors.white,
                    ),
                    child: SelectCuentaDestinoCard(
                      isDarkMode: isDarkMode,
                      cuentaBancariaDestinoSeleccionada:
                          cambipointOperacionesState
                              .cuentaBancariaDestinoSeleccionada,
                      cuentaCorilDestinoSeleccionada: cambipointOperacionesState
                          .cuentaCorilDestinoSeleccionada,
                      tipoCambio: cambipointOperacionesState.tipoCambio ==
                              TipoCambio.compra
                          ? 'soles'
                          : 'dólares',
                    ),
                  ),
                ),
              ),
              if (cambipointOperacionesState.cuentaBancariaOrigenSeleccionada !=
                  null)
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
              if (cambipointOperacionesState.cuentaBancariaOrigenSeleccionada !=
                  null)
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
                            color: isDarkMode
                                ? AppColors.green1
                                : AppColors.green10,
                            strokeWidth: 1,
                            radius: 4,
                          ),
                          child: cambipointOperacionesState.comprobante == null
                              ? GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      uploadComprobante();
                                    });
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                          cambipointOperacionesState
                                              .comprobanteName,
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
                                        ref
                                            .read(cambipointOperacionesProvider
                                                .notifier)
                                            .eliminarComprobante();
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
                padding: const EdgeInsets.only(
                    left: 24, top: 38, right: 24, bottom: 32),
                sliver: SliverToBoxAdapter(
                  child: CustomButton(
                    text: 'REPETIR OPERACIÓN',
                    isEnabled: cambipointOperacionesState
                                .cuentaCorilOrigenSeleccionada !=
                            null ||
                        cambipointOperacionesState
                                .cuentaBancariaOrigenSeleccionada !=
                            null,
                    onTap: () async {
                      if (cambipointOperacionesState
                                  .cuentaBancariaOrigenSeleccionada !=
                              null &&
                          cambipointOperacionesState.comprobante == null) {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) =>
                              const ConfirmacionComprobanteDialog(
                                  estaModificando: true),
                        );
                      } else {
                        await ref
                            .read(cambipointOperacionesProvider.notifier)
                            .addOperacion(
                              cambipointOperacionesState.tipoCambio ==
                                      TipoCambio.compra
                                  ? double.parse(cambipointOperacionesState
                                      .cambioUtilizadoCompra
                                      .replaceAll('S/', ''))
                                  : double.parse(cambipointOperacionesState
                                      .cambioUtilizadoVenta
                                      .replaceAll('S/', '')),
                              cambipointOperacionesState.tipoCambio ==
                                      TipoCambio.compra
                                  ? 'C'
                                  : 'V',
                              cambipointOperacionesState.tipoCambio ==
                                      TipoCambio.compra
                                  ? '2'
                                  : '1',
                              cambipointOperacionesState.tipoCambio ==
                                      TipoCambio.compra
                                  ? double.parse(cambipointOperacionesState.montoMoneda2)
                                  : double.parse(cambipointOperacionesState.montoMoneda1),
                              cambipointOperacionesState.tipoCambio ==
                                      TipoCambio.compra
                                  ? '1'
                                  : '2',
                              cambipointOperacionesState.tipoCambio ==
                                      TipoCambio.compra
                                  ? double.parse(cambipointOperacionesState.montoMoneda1)
                                  : double.parse(cambipointOperacionesState.montoMoneda2),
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
              // SliverPadding(
              //   padding: const EdgeInsets.only(left: 24, right: 24, bottom: 31),
              //   sliver: SliverToBoxAdapter(
              //     child: GestureDetector(
              //       onTap: () {
              //         setState(() {});
              //       },
              //       child: Row(
              //         mainAxisAlignment: MainAxisAlignment.center,
              //         children: [
              //           Container(
              //             width: 36,
              //             height: 36,
              //             decoration: BoxDecoration(
              //               borderRadius: BorderRadius.circular(10),
              //               color: isDarkMode
              //                   ? AppColors.greenBackgroundPopup
              //                   : AppColors.green22,
              //             ),
              //             padding: const EdgeInsets.all(9),
              //             child: SvgPicture.asset(
              //               'assets/icons/heart-icon.svg',
              //               width: 23,
              //               height: 21,
              //               colorFilter: ColorFilter.mode(
              //                 isDarkMode
              //                     ? AppColors.green14
              //                     : AppColors.green23,
              //                 BlendMode.srcIn,
              //               ),
              //             ),
              //           ),
              //           const SizedBox(width: 16),
              //           Text(
              //             'Agregar a favoritos',
              //             style: TextStyle(
              //               fontSize: 16,
              //               fontWeight:
              //                   isDarkMode ? FontWeight.w400 : FontWeight.w500,
              //               color: isDarkMode
              //                   ? Colors.white
              //                   : AppColors.greenBackground2,
              //               height: 18 / 16,
              //               leadingDistribution: TextLeadingDistribution.even,
              //             ),
              //           ),
              //           const SizedBox(width: 43),
              //           Container(
              //             width: 24,
              //             height: 24,
              //             padding: const EdgeInsets.all(5),
              //             decoration: BoxDecoration(
              //               borderRadius: BorderRadius.circular(13),
              //               border: Border.all(
              //                 color: AppColors.green23,
              //                 // color: isDarkMode
              //                 //     ? cambipointOperacionesState
              //                 //             .operacionSeleccionada!.isFavorito
              //                 //         ? AppColors.green1
              //                 //         : AppColors.green5
              //                 //     : cambipointOperacionesState
              //                 //             .operacionSeleccionada!.isFavorito
              //                 //         ? AppColors.green1
              //                 //         : AppColors.green23,
              //               ),
              //               color: isDarkMode
              //                   ? AppColors.greenBackground
              //                   : Colors.white,
              //             ),
              //             // child: cambipointOperacionesState
              //             //         .operacionSeleccionada!.isFavorito
              //             //     ? Container(
              //             //         decoration: BoxDecoration(
              //             //           borderRadius: BorderRadius.circular(13),
              //             //           color: AppColors.green1,
              //             //         ),
              //             //       )
              //             //     : null,
              //           ),
              //         ],
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
