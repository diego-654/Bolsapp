import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/cambio_row_widget.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/select_cuenta_destino_card.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/select_cuenta_origen_card.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/widgets/confirmacion_actualizar_cambio_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/widgets/ver_comprobante_dialog.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointOperacionDetalleScreen extends ConsumerStatefulWidget {
  const CambipointOperacionDetalleScreen({super.key});

  @override
  CambipointOperacionDetalleScreenState createState() =>
      CambipointOperacionDetalleScreenState();
}

class CambipointOperacionDetalleScreenState
    extends ConsumerState<CambipointOperacionDetalleScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final cambipointOperacionesState = ref.watch(cambipointOperacionesProvider);
    final cambipointCambiarState = ref.watch(cambipointCambiarProvider);
    return Scaffold(
      appBar: CustomCambipointAppBar(
        onBack: () {
          context.pop();
        },
        text: 'Resumen de la operación',
      ),
      body: Container(
        color: isDarkMode ? AppColors.greenBackground : Colors.white,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(top: 24, left: 24, bottom: 18),
              sliver: SliverToBoxAdapter(
                child: Text(
                  'Datos de operación',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color:
                        isDarkMode ? Colors.white : AppColors.greenBackground2,
                    height: 18 / 16,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(left: 24, right: 24),
              sliver: SliverToBoxAdapter(
                child: Container(
                  width: 366,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDarkMode
                          ? AppColors.greenBackground2
                          : AppColors.green27,
                    ),
                    color: isDarkMode
                        ? AppColors.greenBackground2
                        : AppColors.green7,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat('dd MMM. yyyy - HH:mm a').format(
                          DateFormat('dd-MM-yyyy HH.mm.ss')
                              .parseUTC(
                                '${cambipointOperacionesState.operacionSeleccionada?.registrationDate} ${cambipointOperacionesState.operacionSeleccionada?.registrationTime}',
                              )
                              .toLocal(),
                        ),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Inter',
                          color: Colors.white,
                          height: 18 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Divider(
                        color:
                            isDarkMode ? AppColors.green24 : AppColors.green20,
                        thickness: 1,
                      ),
                      const SizedBox(height: 8),
                      CambioRow(
                        tipoCambio: cambipointOperacionesState
                                    .operacionSeleccionada?.transactionType ==
                                'COMPRA'
                            ? 'USD'
                            : 'PEN',
                        monto: double.tryParse(cambipointOperacionesState
                                    .operacionSeleccionada?.depositAmount ??
                                '0.0') ??
                            0.0,
                        accionText: 'Envías',
                      ),
                      const SizedBox(height: 16),
                      CambioRow(
                        tipoCambio: cambipointOperacionesState
                                    .operacionSeleccionada?.transactionType ==
                                'VENTA'
                            ? 'USD'
                            : 'PEN',
                        monto: double.tryParse(cambipointOperacionesState
                                    .operacionSeleccionada
                                    ?.remunerationAmount ??
                                '0.0') ??
                            0.0,
                        accionText: 'Recibes',
                      ),
                      const SizedBox(height: 8),
                      Divider(
                        color:
                            isDarkMode ? AppColors.green24 : AppColors.green20,
                        thickness: 1,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                          Text(
                            'S/${double.tryParse(cambipointOperacionesState.operacionSeleccionada?.exchangeRate ?? '0.0')?.toStringAsFixed(3) ?? ''}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Inter',
                              height: 18 / 16,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Divider(
                        color:
                            isDarkMode ? AppColors.green24 : AppColors.green20,
                        thickness: 1,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Estado:',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Inter',
                              height: 18 / 16,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          Text(
                            cambipointOperacionesState
                                    .operacionSeleccionada?.transactionStatus ??
                                '',
                            style: const TextStyle(
                              color: Colors.green,
                              // color: isDarkMode
                              //     ? cambipointOperacionesState
                              //         .estado?.colorDarkMode
                              //     : cambipointOperacionesState
                              //         .estado?.colorLightMode,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Inter',
                              height: 18 / 16,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(
                  top: 24, bottom: 16, left: 24, right: 24),
              sliver: SliverToBoxAdapter(
                child: Text(
                  'Cuenta de origen en ${cambipointOperacionesState.operacionSeleccionada?.transactionType == 'VENTA' ? 'soles' : 'dólares'}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color:
                        isDarkMode ? Colors.white : AppColors.greenBackground2,
                    height: 20 / 18,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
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
                    cuentaBancariaOrigenSeleccionada: cambipointOperacionesState
                        .cuentaBancariaOrigenSeleccionada,
                    cuentaCorilOrigenSeleccionada: cambipointOperacionesState
                        .cuentaCorilOrigenSeleccionada,
                    tipoCambio: cambipointOperacionesState
                                .operacionSeleccionada?.transactionType ==
                            'VENTA'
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
                child: Text(
                  'Cuenta de destino en ${cambipointOperacionesState.operacionSeleccionada?.transactionType == 'COMPRA' ? 'soles' : 'dólares'}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color:
                        isDarkMode ? Colors.white : AppColors.greenBackground2,
                    height: 20 / 18,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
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
                    tipoCambio: cambipointOperacionesState
                                .operacionSeleccionada?.transactionType ==
                            'COMPRA'
                        ? 'soles'
                        : 'dólares',
                  ),
                ),
              ),
            ),
            if (cambipointOperacionesState.comprobante != null &&
                cambipointOperacionesState.cuentaCorilOrigenSeleccionada ==
                    null)
              SliverPadding(
                padding: const EdgeInsets.only(top: 24, left: 24, right: 24),
                sliver: SliverToBoxAdapter(
                  child: GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) {
                          return VerComprobanteDialog(
                            comprobante:
                                cambipointOperacionesState.comprobante!,
                            comprobanteName:
                                cambipointOperacionesState.comprobanteName,
                          );
                        },
                      );
                    },
                    child: Container(
                      height: 96,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppColors.green4,
                        ),
                        color: isDarkMode
                            ? AppColors.greenBackground2
                            : Colors.white,
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 16),
                          SvgPicture.asset(
                            'assets/icons/paperclip.svg',
                            width: 32,
                            height: 32,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.green14
                                  : AppColors.green10,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Comprobante adjuntado',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Inter',
                                  color: isDarkMode
                                      ? AppColors.green14
                                      : AppColors.green10,
                                  height: 16 / 14,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              const SizedBox(height: 11),
                              Text(
                                cambipointOperacionesState.comprobanteName
                                    .toUpperCase(),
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
                          SvgPicture.asset(
                            'assets/icons/arrow_right.svg',
                            width: 32,
                            height: 32,
                            colorFilter: ColorFilter.mode(
                              isDarkMode ? AppColors.green1 : AppColors.green10,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(width: 24),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            if (cambipointOperacionesState.operacionSeleccionada!.situation !=
                    "3" &&
                cambipointOperacionesState.operacionSeleccionada!.status !=
                    "REG")
              SliverPadding(
                padding: const EdgeInsets.only(
                    top: 24, left: 24, right: 24, bottom: 32),
                sliver: SliverToBoxAdapter(
                  child: CustomButton(
                    text: 'REPETIR OPERACIÓN',
                    isEnabled: cambipointCambiarState.horarioHabilitado &&
                        cambipointOperacionesState
                            .operacionSeleccionada!.tieneSaldo,
                    onTap: () {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) {
                          return const ConfirmacionActualizarCambioDialog();
                        },
                      );
                    },
                    radius: 8,
                    height: 58,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            if (cambipointOperacionesState.operacionSeleccionada!.situation !=
                    "3" &&
                cambipointOperacionesState.operacionSeleccionada!.status !=
                    "REG")
              SliverPadding(
                padding: const EdgeInsets.only(left: 24, right: 24, bottom: 31),
                sliver: SliverToBoxAdapter(
                  child: GestureDetector(
                    onTap: () {
                      ref
                          .read(cambipointOperacionesProvider.notifier)
                          .toggleFavorite();
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: isDarkMode
                                ? AppColors.greenBackgroundPopup
                                : AppColors.green22,
                          ),
                          padding: const EdgeInsets.all(9),
                          child: SvgPicture.asset(
                            'assets/icons/heart-icon.svg',
                            width: 23,
                            height: 21,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.green14
                                  : AppColors.green23,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          'Agregar a favoritos',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight:
                                isDarkMode ? FontWeight.w400 : FontWeight.w500,
                            fontFamily: 'Inter',
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.greenBackground2,
                            height: 18 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(width: 43),
                        Container(
                          width: 24,
                          height: 24,
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(
                              color: isDarkMode
                                  ? cambipointOperacionesState
                                              .operacionSeleccionada!
                                              .favoriteFlag ==
                                          "1"
                                      ? AppColors.green1
                                      : AppColors.green5
                                  : cambipointOperacionesState
                                              .operacionSeleccionada!
                                              .favoriteFlag !=
                                          "1"
                                      ? AppColors.green1
                                      : AppColors.green23,
                            ),
                            color: isDarkMode
                                ? AppColors.greenBackground
                                : Colors.white,
                          ),
                          child: cambipointOperacionesState
                                      .operacionSeleccionada!.favoriteFlag ==
                                  "1"
                              ? Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(13),
                                    color: AppColors.green1,
                                  ),
                                )
                              : null,
                        ),
                      ],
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
