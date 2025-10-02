import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/models/cambipoint_ctas_bancarias_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/providers/cambipoint_ctas_bancarias_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/widgets/cuenta_bancaria_card.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointCtasBancariasScreen extends ConsumerStatefulWidget {
  const CambipointCtasBancariasScreen({super.key});

  @override
  CambipointCtasBancariasScreenState createState() =>
      CambipointCtasBancariasScreenState();
}

class CambipointCtasBancariasScreenState
    extends ConsumerState<CambipointCtasBancariasScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final cambipointCtasBancariasState =
        ref.watch(cambipointCtasBancariasProvider);
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/home');
      },
      child: Scaffold(
        appBar: CustomCambipointAppBar(
          canPop: false,
          onBack: () {
            context.go('/home');
          },
          text: 'Mis Cuentas Bancarias',
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.greenBackground : Colors.white,
          ),
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 20,
            bottom: 19 + MediaQuery.of(context).padding.bottom,
          ),
          child: CustomButton(
            text: 'AGREGAR CUENTA BANCARIA',
            width: 366,
            height: 58,
            onTap: () {
              ref.read(cambipointCtasBancariasProvider.notifier).initData();
              routerMobile.push('/cambipoint-nueva-cta-bancaria');
            },
            fontSize: 16,
            fontWeight: FontWeight.w600,
            icon: 'assets/icons/plus-icon.svg',
          ),
        ),
        body: Container(
          color: isDarkMode ? AppColors.greenBackground : Colors.white,
          child: cambipointCtasBancariasState.ctasBancarias.isNotEmpty
              ? CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.all(24),
                      sliver: SliverToBoxAdapter(
                        child: GestureDetector(
                          onTap: () {
                            routerMobile
                                .push('/cambipoint-filtro-ctas-bancarias');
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
                              color: isDarkMode
                                  ? AppColors.greenBackground
                                  : Colors.white,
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
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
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
                    ),
                    if (cambipointCtasBancariasState.bancoFilterSeleccionado !=
                            null ||
                        cambipointCtasBancariasState
                                .tipoMonedaFilterSeleccionado !=
                            null ||
                        cambipointCtasBancariasState.estadoFilterSeleccionado !=
                            null)
                      SliverPadding(
                        padding: const EdgeInsets.only(bottom: 24, left: 24),
                        sliver: SliverToBoxAdapter(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (cambipointCtasBancariasState
                                        .bancoFilterSeleccionado !=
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
                                          cambipointCtasBancariasState
                                                  .bancoFilterSeleccionado
                                                  ?.nombre ??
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
                                          onTap: () {
                                            ref
                                                .read(
                                                    cambipointCtasBancariasProvider
                                                        .notifier)
                                                .clearBancoFilter();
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
                                if (cambipointCtasBancariasState
                                        .tipoMonedaFilterSeleccionado !=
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
                                          cambipointCtasBancariasState
                                                  .tipoMonedaFilterSeleccionado
                                                  ?.nombre ??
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
                                          onTap: () {
                                            ref
                                                .read(
                                                    cambipointCtasBancariasProvider
                                                        .notifier)
                                                .clearTipoMonedaFilter();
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
                                if (cambipointCtasBancariasState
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
                                          cambipointCtasBancariasState
                                                  .estadoFilterSeleccionado
                                                  ?.nombre ??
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
                                          onTap: () {
                                            ref
                                                .read(
                                                    cambipointCtasBancariasProvider
                                                        .notifier)
                                                .clearEstadoFilter();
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
                      ),
                    SliverPadding(
                      padding: const EdgeInsets.only(
                          bottom: 24, left: 24, right: 24),
                      sliver: SliverList.separated(
                        itemBuilder: (BuildContext context, int index) {
                          final CuentaBancaria cuentaBancaria = ref
                              .read(cambipointCtasBancariasProvider.notifier)
                              .getCtasBancariasFiltradas()[index];
                          return CuentaBancariaCard(
                            isDarkMode: isDarkMode,
                            clienteNombre: cuentaBancaria.clienteNombre,
                            cuentaNombre: cuentaBancaria.cuentaNombre,
                            nroCuenta: cuentaBancaria.nroCuenta,
                            cuentaIcono: cuentaBancaria.cuentaIcono,
                            tipoCambio: cuentaBancaria.tipoCambio,
                            estado: cuentaBancaria.estado,
                            ctaBancaria: cuentaBancaria,
                            onTap: () {
                              ref
                                  .read(
                                      cambipointCtasBancariasProvider.notifier)
                                  .selectCtaBancaria(cuentaBancaria);
                              // print(cambipointCtasBancariasState
                              //     .ctaBancariaSeleccionada!.cuentaNombre);
                              // routerMobile
                              //     .push('/cambipoint-operacion-detalle');
                            },
                          );
                        },
                        itemCount: ref
                            .read(cambipointCtasBancariasProvider.notifier)
                            .getCtasBancariasFiltradas()
                            .length,
                        separatorBuilder: (BuildContext context, int index) {
                          return const SizedBox(height: 24);
                        },
                      ),
                    ),
                  ],
                )
              : Center(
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
                          'assets/icons/sin-cuentas-icon.svg',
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
                        'En estos momentos no contamos con\ncuentas bancarias agregadas.',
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
        ),
      ),
    );
  }
}
