import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/mis_cuentas/provider/mis_cuentas_provider.dart';
import 'package:sab_bolsapp/features/mis_cuentas/widgets/mobile/card_movimiento.dart';
import 'package:sab_bolsapp/features/mis_cuentas/widgets/mobile/cuenta_dialog.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

const List<String> opciones = [
  'Todos',
  'Venta',
  'Compra',
  'Dividendos',
  'Intereses',
  'Depósitos',
  'Retiros',
];

class MiCuentaMobileView extends ConsumerStatefulWidget {
  const MiCuentaMobileView({
    super.key,
    required this.tipoMoneda,
  });
  final TipoMoneda tipoMoneda;

  @override
  MiCuentaMobileViewState createState() => MiCuentaMobileViewState();
}

class MiCuentaMobileViewState extends ConsumerState<MiCuentaMobileView> {
  String seleccionado = opciones[0];

  cambiarMovimiento(String value) {
    setState(() {
      seleccionado = value;
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final cuentaState = ref.watch(cuentaProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Scaffold(
      appBar: CustomMenuBar(
        onBack: () {
          AppRouter.pop(cuentaState.previousScreen == PreviousScreen.dashboard
              ? '/dashboard'
              : cuentaState.previousScreen == PreviousScreen.misCuentasDashboard
                  ? '/mis-cuentas'
                  : '/mis-cuentas-home');
        },
        text: widget.tipoMoneda == TipoMoneda.pen
            ? 'Mi cuenta soles'
            : 'Mi cuenta dólares',
      ),
      body: Container(
        color: isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.only(
                  left: 24,
                  right: 24,
                  top: 24,
                ),
                child: Column(
                  children: [
                    Container(
                      height: 153,
                      width: double.infinity,
                      padding:
                          const EdgeInsets.only(left: 16, right: 15, top: 14),
                      decoration: BoxDecoration(
                        color: isDarkMode ? AppColors.azul6 : Colors.white,
                        border: Border.all(
                          color: isDarkMode
                              ? AppColors.ctaC300
                              : AppColors.primarioLight,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Saldo disponible',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 18 / 15,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            cuentaState
                                    .misCuentasData?.detalle.saldoDisponible ??
                                '',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 26.4 / 22,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const SizedBox(
                            height: 14,
                          ),
                          Container(
                            color: isDarkMode
                                ? AppColors.ctaC300
                                : AppColors.primarioLight,
                            width: double.infinity,
                            height: 1,
                            constraints: const BoxConstraints(maxWidth: 332.5),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Text(
                            'Saldo contable',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 18 / 15,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            cuentaState.misCuentasData?.detalle.saldoContable ??
                                '',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 26.4 / 22,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    Text(
                      'Mis movimientos',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 21.6 / 18,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // SliverPadding(
            //   padding: const EdgeInsetsDirectional.symmetric(
            //     vertical: 20,
            //   ),
            //   sliver: SliverToBoxAdapter(
            //     child: SizedBox(
            //       height: 35,
            //       child: ListView.builder(
            //         // itemExtent: 150,
            //         padding: const EdgeInsets.symmetric(
            //           horizontal: 24,
            //         ),
            //         scrollDirection: Axis.horizontal,
            //         itemBuilder: (context, index) => Container(
            //           margin: const EdgeInsets.only(
            //             right: 8,
            //           ),
            //           child: SizedBox(
            //             height: 35,
            //             child: FiltroCuenta(
            //               seleccionado: seleccionado,
            //               option: opciones[index],
            //               changeOption: () async {
            //                 cambiarMovimiento(opciones[index]);
            //               },
            //             ),
            //           ),
            //         ),
            //         itemCount: opciones.length,
            //       ),
            //     ),
            //   ),
            // ),
            SliverPadding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 24,
                vertical: 15,
              ),
              sliver: SliverList.separated(
                itemBuilder: (context, index) {
                  return Center(
                    child: CardMovimientoMobile(
                      movimiento: cuentaState.misCuentasData?.movimientos[index],
                      onPress: () {
                        showDialog(
                          context: context,
                          barrierColor:
                              Colors.black.withOpacity(isDarkMode ? 0.6 : 0.4),
                          builder: (context) {
                            return CuentaDialog(
                              movimiento: cuentaState
                                  .misCuentasData?.movimientos[index],
                            );
                          },
                        );
                      },
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return const SizedBox(
                    height: 16,
                  );
                },
                itemCount: cuentaState.misCuentasData?.movimientos.length ?? 0,
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(
                height: 30,
              ),
            )
          ],
        ),
      ),
    );
  }
}
