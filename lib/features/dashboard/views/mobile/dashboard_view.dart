import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/providers/dashboard_provider.dart';
import 'package:sab_bolsapp/features/dashboard/widgets/mobile/card_dashboard.dart';
import 'package:sab_bolsapp/features/dashboard/widgets/mobile/info_dashboard.dart';
import 'package:sab_bolsapp/features/home/widgets/app_bar_home.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class DashboardMobileView extends ConsumerStatefulWidget {
  const DashboardMobileView({super.key});

  @override
  DashboardScreenState createState() => DashboardScreenState();
}

class DashboardScreenState extends ConsumerState<DashboardMobileView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final currentWidth = MediaQuery.of(context).size.width;
    const double paddingLateral = 15;
    const double gapGrid = 12;
    final dashboardState = ref.watch(dashboardProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final moneda = ref.watch(monedaProvider).tipoMoneda;

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/home');
      },
      child: Scaffold(
        appBar: AppBarHome(
          onBack: () {
            context.go('/home');
          },
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          color:
              isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.only(
                    left: paddingLateral,
                    right: paddingLateral,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      const InfoDashboard(),
                      const SizedBox(
                        height: 24,
                      ),
                      Container(
                        alignment: Alignment.topLeft,
                        child: Text(
                          'Mi portafolio ${moneda == TipoMoneda.pen ? 'soles' : 'dólares'}',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 21.6 / 18,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.only(
                  top: 20,
                  left: 15,
                  right: 15,
                  bottom: 12,
                ),
                sliver: SliverGrid.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio:
                      (currentWidth - (2 * paddingLateral) - gapGrid) /
                          (2 * 140),
                  children: [
                    CardDashboard(
                      title:
                          'Mi cuenta\n${moneda == TipoMoneda.pen ? 'soles' : 'dólares'}',
                      valor: (moneda == TipoMoneda.pen
                              ? dashboardState
                                  .dataDashboard?.saldoDisponible.sol
                              : dashboardState
                                  .dataDashboard?.saldoDisponible.usd) ??
                          '',
                      porcentaje: (moneda == TipoMoneda.pen
                              ? dashboardState.dataDashboard?.saldoDisponible
                                  .porcentajeSoles
                              : dashboardState.dataDashboard?.saldoDisponible
                                  .porcentajeDolares) ??
                          '',
                      location: moneda == TipoMoneda.pen
                          ? '/mi-cuenta-soles'
                          : '/mi-cuenta-dolares',
                      icon: 'assets/icons/piggy_bank.svg',
                    ),
                    CardDashboard(
                      title: 'Fondos',
                      valor: (moneda == TipoMoneda.pen
                              ? dashboardState.dataDashboard?.fondos.sol
                              : dashboardState.dataDashboard?.fondos.usd) ??
                          '',
                      porcentaje: (moneda == TipoMoneda.pen
                              ? dashboardState
                                  .dataDashboard?.fondos.porcentajeSoles
                              : dashboardState
                                  .dataDashboard?.fondos.porcentajeDolares) ??
                          '',
                      location: '/fondos',
                      icon: 'assets/icons/safe_icon.svg',
                    ),
                    CardDashboard(
                      title: 'Renta fija',
                      valor: (moneda == TipoMoneda.pen
                              ? dashboardState.dataDashboard?.rentaFija.sol
                              : dashboardState.dataDashboard?.rentaFija.usd) ??
                          '',
                      porcentaje: (moneda == TipoMoneda.pen
                              ? dashboardState
                                  .dataDashboard?.rentaFija.porcentajeSoles
                              : dashboardState.dataDashboard?.rentaFija
                                  .porcentajeDolares) ??
                          '',
                      location: '/renta-fija',
                      icon: 'assets/icons/coins_hand.svg',
                    ),
                    CardDashboard(
                      title: 'Acciones',
                      valor: (moneda == TipoMoneda.pen
                              ? dashboardState.dataDashboard?.acciones.sol
                              : dashboardState.dataDashboard?.acciones.usd) ??
                          '',
                      porcentaje: (moneda == TipoMoneda.pen
                              ? dashboardState
                                  .dataDashboard?.acciones.porcentajeSoles
                              : dashboardState
                                  .dataDashboard?.acciones.porcentajeDolares) ??
                          '',
                      location: '/acciones',
                      icon: 'assets/icons/bar_chart.svg',
                    ),
                    CardDashboard(
                      title: 'Reporte\nacreedor',
                      valor: (moneda == TipoMoneda.pen
                              ? dashboardState.dataDashboard?.montoAcreedor.sol
                              : dashboardState
                                  .dataDashboard?.montoAcreedor.usd) ??
                          '',
                      porcentaje: (moneda == TipoMoneda.pen
                              ? dashboardState
                                  .dataDashboard?.montoAcreedor.porcentajeSoles
                              : dashboardState.dataDashboard?.montoAcreedor
                                  .porcentajeDolares) ??
                          '',
                      location: '/acreedor',
                      icon: 'assets/icons/coins_stacked.svg',
                    ),
                    CardDashboard(
                      title: 'Reporte\ndeudor',
                      valor: (moneda == TipoMoneda.pen
                              ? dashboardState.dataDashboard?.montoDeudor.sol
                              : dashboardState
                                  .dataDashboard?.montoDeudor.usd) ??
                          '',
                      porcentaje: (moneda == TipoMoneda.pen
                              ? dashboardState
                                  .dataDashboard?.montoDeudor.porcentajeSoles
                              : dashboardState.dataDashboard?.montoDeudor
                                  .porcentajeDolares) ??
                          '',
                      location: '/deudor',
                      icon: 'assets/icons/trend_down.svg',
                    ),
                  ],
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(
                  height: 56,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
