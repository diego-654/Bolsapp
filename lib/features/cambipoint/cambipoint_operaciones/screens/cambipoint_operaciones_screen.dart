import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/models/cambipoint_lista_operaciones_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/widgets/operacion_card.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointOperacionesScreen extends ConsumerStatefulWidget {
  const CambipointOperacionesScreen({super.key});

  @override
  CambipointOperacionesScreenState createState() =>
      CambipointOperacionesScreenState();
}

class CambipointOperacionesScreenState
    extends ConsumerState<CambipointOperacionesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(cambipointOperacionesProvider.notifier).initData();
      await ref.read(cambipointOperacionesProvider.notifier).getOperaciones();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final cambipointOperacionesState = ref.watch(cambipointOperacionesProvider);
    // final cambipointCambiarState = ref.watch(cambipointCambiarProvider);
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/home');
      },
      child: Scaffold(
        key: const Key('cambipoint_operaciones_screen'),
        appBar: CustomCambipointAppBar(
          canPop: false,
          onBack: () {
            context.go('/home');
          },
          text: 'Mis operaciones',
        ),
        body: Container(
          color: isDarkMode ? AppColors.greenBackground : Colors.white,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(24),
                child: GestureDetector(
                  onTap: () {
                    routerMobile.push('/cambipoint-filtro-operaciones');
                  },
                  child: Container(
                    width: 366,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 11),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.green24,
                      ),
                      color:
                          isDarkMode ? AppColors.greenBackground : Colors.white,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: isDarkMode
                                ? AppColors.greenBackgroundPopup
                                : AppColors.green15,
                          ),
                          padding: const EdgeInsets.all(9),
                          child: SvgPicture.asset(
                            'assets/icons/filter-icon.svg',
                            width: 21,
                            height: 21,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.green14
                                  : AppColors.green18,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        const SizedBox(width: 18),
                        Text(
                          'Filtrar',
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
                        const Spacer(),
                        SizedBox(
                          width: 28,
                          height: 28,
                          child: SvgPicture.asset(
                            'assets/icons/arrow_right.svg',
                            width: 7,
                            height: 14,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.green1
                                  : AppColors.greenBackground2,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (cambipointOperacionesState.tipoFilterSeleccionado != null ||
                  cambipointOperacionesState.estadoFilterSeleccionado != null ||
                  (cambipointOperacionesState.fechaDesde != null &&
                      cambipointOperacionesState.fechaHasta != null))
                Padding(
                  padding: const EdgeInsets.only(bottom: 24, left: 24),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (cambipointOperacionesState.tipoFilterSeleccionado !=
                            null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isDarkMode
                                    ? AppColors.green5
                                    : AppColors.green29,
                              ),
                              color: isDarkMode
                                  ? AppColors.greenBackground
                                  : Colors.white,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  cambipointOperacionesState
                                          .tipoFilterSeleccionado?.nombre ??
                                      '',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.greenBackground2,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                GestureDetector(
                                  onTap: () async {
                                    ref
                                        .read(cambipointOperacionesProvider
                                            .notifier)
                                        .clearTipoFilter();
                                    await ref
                                        .read(cambipointOperacionesProvider
                                            .notifier)
                                        .getOperaciones();
                                  },
                                  child: SvgPicture.asset(
                                    'assets/icons/close_icon.svg',
                                    width: 21,
                                    height: 21,
                                    colorFilter: ColorFilter.mode(
                                      isDarkMode
                                          ? AppColors.green2
                                          : AppColors.greenBackground2,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 14),
                        if (cambipointOperacionesState
                                .estadoFilterSeleccionado !=
                            null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isDarkMode
                                    ? AppColors.green5
                                    : AppColors.green29,
                              ),
                              color: isDarkMode
                                  ? AppColors.greenBackground
                                  : Colors.white,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  cambipointOperacionesState
                                          .estadoFilterSeleccionado?.nombre ??
                                      '',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.greenBackground2,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                GestureDetector(
                                  onTap: () async {
                                    ref
                                        .read(cambipointOperacionesProvider
                                            .notifier)
                                        .clearEstadoFilter();
                                    await ref
                                        .read(cambipointOperacionesProvider
                                            .notifier)
                                        .getOperaciones();
                                  },
                                  child: SvgPicture.asset(
                                    'assets/icons/close_icon.svg',
                                    width: 21,
                                    height: 21,
                                    colorFilter: ColorFilter.mode(
                                      isDarkMode
                                          ? AppColors.green2
                                          : AppColors.greenBackground2,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 14),
                        if (cambipointOperacionesState.fechaDesde != null ||
                            cambipointOperacionesState.fechaHasta != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isDarkMode
                                    ? AppColors.green5
                                    : AppColors.green29,
                              ),
                              color: isDarkMode
                                  ? AppColors.greenBackground
                                  : Colors.white,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${cambipointOperacionesState.fechaDesdeString} - ${cambipointOperacionesState.fechaHastaString}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.greenBackground2,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                GestureDetector(
                                  onTap: () async {
                                    ref
                                        .read(cambipointOperacionesProvider
                                            .notifier)
                                        .clearFechaDesde();
                                    ref
                                        .read(cambipointOperacionesProvider
                                            .notifier)
                                        .clearFechaHasta();
                                    await ref
                                        .read(cambipointOperacionesProvider
                                            .notifier)
                                        .getOperaciones();
                                  },
                                  child: SvgPicture.asset(
                                    'assets/icons/close_icon.svg',
                                    width: 21,
                                    height: 21,
                                    colorFilter: ColorFilter.mode(
                                      isDarkMode
                                          ? AppColors.green2
                                          : AppColors.greenBackground2,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              // if (cambipointCambiarState.nuevaOperacion)
              //   Padding(
              //     padding:
              //         const EdgeInsets.only(bottom: 24, left: 24, right: 24),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Text(
              //           'Ultima operación',
              //           style: TextStyle(
              //             fontSize: 16,
              //             fontWeight: FontWeight.w500,
              //             color: isDarkMode
              //                 ? Colors.white
              //                 : AppColors.greenBackground2,
              //             height: 18 / 16,
              //             leadingDistribution: TextLeadingDistribution.even,
              //           ),
              //         ),
              //         const SizedBox(height: 16),
              //         OperacionCard(
              //           isDarkMode: isDarkMode,
              //           nuevaOperacion: true,
              //           operacionId: cambipointCambiarState
              //                   .operacion?.idOperation
              //                   .toString() ??
              //               '',
              //           fecha: DateFormat('dd MMM. yyyy - HH:mm a').format(
              //             DateFormat('dd-MM-yyyy HH.mm.ss')
              //                 .parseUTC(
              //                   '${cambipointCambiarState.operacion?.registrationDate} ${cambipointCambiarState.operacion?.registrationTime}',
              //                 )
              //                 .toLocal(),
              //           ),
              //           montoMoneda1: double.tryParse(cambipointCambiarState
              //                       .operacion?.depositAmount ??
              //                   "") ??
              //               0.0,
              //           montoMoneda2: double.tryParse(cambipointCambiarState
              //                       .operacion?.remunerationAmount ??
              //                   "") ??
              //               0.0,
              //           tipoCambio:
              //               cambipointCambiarState.operacion?.transactionType ??
              //                   '',
              //           cambioUtilizado:
              //               cambipointCambiarState.operacion?.exchangeRate ??
              //                   '',
              //           status: cambipointCambiarState.operacion?.status ?? '',
              //           situationCode:
              //               cambipointCambiarState.operacion?.situationCode ??
              //                   '',
              //           onTap: () async {
              //             await ref
              //                 .read(cambipointOperacionesProvider.notifier)
              //                 .setOperacionId(cambipointCambiarState
              //                         .operacion?.idOperation
              //                         .toString() ??
              //                     '');
              //             await ref
              //                 .read(cambipointOperacionesProvider.notifier)
              //                 .verDetalleOperacion();

              //             routerMobile.push('/cambipoint-operacion-detalle');
              //           },
              //         ),
              //         const SizedBox(height: 16),
                //       Divider(
                //         color:
                //             isDarkMode ? AppColors.green24 : AppColors.green20,
                //         thickness: 1,
                //       ),
                //     ],
                //   ),
                // ),
              if (cambipointOperacionesState.operacionesProcesadas.isNotEmpty)
                Expanded(
                  child: CustomScrollView(
                    shrinkWrap: true,
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.only(
                            bottom: 24, left: 24, right: 24),
                        sliver: SliverList.separated(
                          itemBuilder: (BuildContext context, int index) {
                            final operaciones = cambipointOperacionesState
                                .operacionesProcesadas;
                            if (index >= operaciones.length) {
                              return const SizedBox.shrink(); // Safety check
                            }
                            final Operacion operacion =
                                operaciones[index]; // Safety check
                            return OperacionCard(
                              isDarkMode: isDarkMode,
                              operacionId: operacion.idOperation.toString(),
                              fecha:
                                  DateFormat('dd MMM. yyyy - HH:mm a').format(
                                DateFormat('dd-MM-yyyy HH.mm.ss')
                                    .parseUTC(
                                      '${operacion.registrationDate} ${operacion.registrationTime}',
                                    )
                                    .toLocal(),
                              ),
                              montoMoneda1:
                                  double.tryParse(operacion.depositAmount) ??
                                      0.0,
                              montoMoneda2: double.tryParse(
                                      operacion.remunerationAmount) ??
                                  0.0,
                              tipoCambio: operacion.transactionType,
                              cambioUtilizado: operacion.exchangeRate,
                              status: operacion.status,
                              situationCode: operacion.situationCode,
                              onTap: () async {
                                await ref
                                    .read(
                                        cambipointOperacionesProvider.notifier)
                                    .setOperacionId(
                                        operacion.idOperation.toString());
                                await ref
                                    .read(
                                        cambipointOperacionesProvider.notifier)
                                    .verDetalleOperacion();

                                routerMobile
                                    .push('/cambipoint-operacion-detalle');
                              },
                              tieneSaldo: operacion.tieneSaldo,
                            );
                          },
                          itemCount: cambipointOperacionesState
                              .operacionesProcesadas.length,
                          separatorBuilder: (BuildContext context, int index) {
                            return const SizedBox(height: 24);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              if (cambipointOperacionesState.operacionesProcesadas.isEmpty &&
                      cambipointOperacionesState.estadoFilterSeleccionado ==
                          null ||
                  cambipointOperacionesState.tipoFilterSeleccionado == null ||
                  (cambipointOperacionesState.fechaDesde != null &&
                      cambipointOperacionesState.fechaHasta != null))
                const SizedBox(height: 65),
              if (cambipointOperacionesState.operacionesProcesadas.isEmpty)
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 89,
                        height: 89,
                        padding: const EdgeInsets.all(21),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: isDarkMode
                              ? AppColors.greenBackground2
                              : AppColors.green15,
                        ),
                        child: SvgPicture.asset(
                          'assets/icons/sin-operaciones-icon.svg',
                          width: 48,
                          height: 48,
                          colorFilter: ColorFilter.mode(
                            isDarkMode ? AppColors.green26 : AppColors.green25,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Text(
                        'En este momento no tienes\noperaciones realizadas.',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Inter',
                          color: isDarkMode
                              ? Colors.white
                              : AppColors.greenBackground2,
                          height: 22 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
