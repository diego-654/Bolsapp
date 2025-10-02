import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/mis_cuentas/provider/mis_cuentas_provider.dart';
import 'package:sab_bolsapp/features/mis_cuentas/widgets/web/card_movimiento.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class MiCuentaWebView extends ConsumerStatefulWidget {
  const MiCuentaWebView({
    super.key,
    required this.tipoMoneda,
  });
  final TipoMoneda tipoMoneda;

  @override
  MiCuentaWebViewState createState() => MiCuentaWebViewState();
}

class MiCuentaWebViewState extends ConsumerState<MiCuentaWebView> {
  @override
  Widget build(BuildContext context) {
    final cuentaState = ref.watch(cuentaProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final route = GoRouterState.of(context).uri.toString();

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {
                context.go(route.toString().contains('dashboard')
                    ? '/dashboard'
                    : '/mis-cuentas');
              },
              child: Container(
                padding: const EdgeInsets.only(
                  top: 24,
                  bottom: 12,
                ),
                margin: const EdgeInsets.only(
                  left: 32,
                  right: 32,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isDarkMode
                          ? AppColors.primarioLight
                          : AppColors.azul4,
                      width: 0.5,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/chevron-right.svg',
                      height: 28,
                      width: 28,
                      colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.secundariosSec03
                            : AppColors.secundariosSec03,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(
                      width: 16,
                    ),
                    Text(
                      widget.tipoMoneda == TipoMoneda.pen
                          ? 'Mi cuenta soles'
                          : 'Mi cuenta dólares',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 18 / 15,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.only(
                      top: 32,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: Container(
                            height: 99,
                            constraints: const BoxConstraints(
                              minWidth: 498,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  isDarkMode ? AppColors.azul6 : Colors.white,
                              border: Border.all(
                                color: isDarkMode
                                    ? AppColors.ctaC300
                                    : AppColors.primario300,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.only(
                                    top: 24,
                                    left: 24,
                                    right: 24,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Text(
                                        cuentaState.misCuentasData?.detalle
                                                .saldoDisponible ??
                                            '',
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w700,
                                          color: isDarkMode
                                              ? Colors.white
                                              : AppColors.primario300,
                                          height: 29 / 24,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: 1.5,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 19.5,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.only(
                                    top: 24,
                                    left: 32,
                                    right: 24,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Saldo contable',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                          color: isDarkMode
                                              ? Colors.white
                                              : AppColors.primario300,
                                          height: 18 / 15,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Text(
                                        cuentaState.misCuentasData?.detalle
                                                .saldoContable ??
                                            '',
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w700,
                                          color: isDarkMode
                                              ? Colors.white
                                              : AppColors.primario300,
                                          height: 29 / 24,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 32,
                        ),
                        Container(
                          color: isDarkMode
                              ? AppColors.primariosDarkPri3
                              : AppColors.white,
                          height: 62,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Mis movimientos',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 22 / 18,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // const FiltroMovimientoWeb(),
                        Container(
                          color: isDarkMode
                              ? AppColors.primariosDarkPri3
                              : AppColors.white,
                          height: 46,
                          child: Row(
                              children: encabezados.map((e) {
                            return Expanded(
                              flex: e.flex,
                              child: Center(
                                child: Text(
                                  e.label,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    color: isDarkMode
                                        ? AppColors.bodyB2B2Book
                                        : AppColors.secundariosSec09,
                                    height: 18 / 15,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                              ),
                            );
                          }).toList()),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverList.builder(
                  itemBuilder: (context, index) {
                    return Center(
                      child: CardMovimientoWeb(
                        movimiento:
                            cuentaState.misCuentasData?.movimientos[index],
                      ),
                    );
                  },
                  itemCount:
                      cuentaState.misCuentasData?.movimientos.length ?? 0,
                ),
                const SliverToBoxAdapter(
                  child: SizedBox(
                    height: 30,
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

List<Encabezado> encabezados = [
  Encabezado(label: 'Operación', flex: 100),
  Encabezado(label: 'Concepto', flex: 100),
  Encabezado(label: 'Monto', flex: 100),
  Encabezado(label: 'Saldo', flex: 100),
  Encabezado(label: 'Fecha de movimiento', flex: 100),
];

class Encabezado {
  String label;
  int flex;
  Encabezado({
    required this.label,
    required this.flex,
  });
}
