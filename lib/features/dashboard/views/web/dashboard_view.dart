import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/providers/dashboard_provider.dart';
import 'package:sab_bolsapp/features/dashboard/widgets/web/card_dashboard.dart';
import 'package:sab_bolsapp/features/dashboard/widgets/web/info_dashboard.dart';
import 'package:sab_bolsapp/features/shared/constants/constants.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

const double paddingHorizontal = 24;
const double gridSpacing = 24;
const int crossAxisCount = 3;
const double spacingRow = 24;
const double textHeight1 = 24;
const double textSpacing1 = 16;

class DashboardWebView extends ConsumerStatefulWidget {
  const DashboardWebView({super.key});

  @override
  DashboardWebViewState createState() => DashboardWebViewState();
}

class DashboardWebViewState extends ConsumerState<DashboardWebView> {
  @override
  Widget build(BuildContext context) {
    final dashboardState = ref.watch(dashboardProvider);
    final moneda = ref.watch(monedaProvider).tipoMoneda;
    final screen = MediaQuery.of(context);
    double widthCard = (screen.size.width -
            widthSidebarWeb -
            paddingHorizontal * 2 -
            widthInfoDashboard -
            spacingRow -
            (crossAxisCount - 1) * gridSpacing) /
        crossAxisCount;

    double heightCard =
        (heightInfoDashboard - textHeight1 - textSpacing1 - gridSpacing) / 2;
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: paddingHorizontal,
                vertical: 32,
              ),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: heightInfoDashboard,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const InfoDashboardWeb(),
                        const SizedBox(
                          width: spacingRow,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                'Mi portafolio ${moneda == TipoMoneda.pen ? 'soles' : 'dólares'}',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: textHeight1 / 20,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              const SizedBox(
                                height: textSpacing1,
                              ),
                              Expanded(
                                child: GridView.count(
                                  crossAxisCount: 3,
                                  mainAxisSpacing: gridSpacing,
                                  crossAxisSpacing: gridSpacing,
                                  childAspectRatio: widthCard / heightCard,
                                  shrinkWrap: true,
                                  clipBehavior: Clip.none,
                                  children: [
                                    CardDashboardWeb(
                                      title:
                                          'Mi cuenta\n${moneda == TipoMoneda.pen ? 'soles' : 'dólares'}',
                                      valor: (moneda == TipoMoneda.pen
                                              ? dashboardState.dataDashboard
                                                  ?.saldoDisponible.sol
                                              : dashboardState.dataDashboard
                                                  ?.saldoDisponible.usd) ??
                                          '',
                                      porcentaje: (moneda == TipoMoneda.pen
                                              ? dashboardState
                                                  .dataDashboard
                                                  ?.saldoDisponible
                                                  .porcentajeSoles
                                              : dashboardState
                                                  .dataDashboard
                                                  ?.saldoDisponible
                                                  .porcentajeDolares) ??
                                          '',
                                      location: moneda == TipoMoneda.pen
                                          ? '/cuenta-soles-dashboard'
                                          : '/cuenta-dolares-dashboard',
                                      //location: '/dashboard',
                                      icon: 'assets/icons/piggy_bank.svg',
                                    ),
                                    CardDashboardWeb(
                                      title: 'Fondos',
                                      valor: (moneda == TipoMoneda.pen
                                              ? dashboardState
                                                  .dataDashboard?.fondos.sol
                                              : dashboardState
                                                  .dataDashboard?.fondos.usd) ??
                                          '',
                                      porcentaje: (moneda == TipoMoneda.pen
                                              ? dashboardState.dataDashboard
                                                  ?.fondos.porcentajeSoles
                                              : dashboardState.dataDashboard
                                                  ?.fondos.porcentajeDolares) ??
                                          '',
                                      location: '/fondos',
                                      // location: '/dashboard',
                                      icon: 'assets/icons/safe_icon.svg',
                                    ),
                                    CardDashboardWeb(
                                      title: 'Renta fija',
                                      valor: (moneda == TipoMoneda.pen
                                              ? dashboardState
                                                  .dataDashboard?.rentaFija.sol
                                              : dashboardState.dataDashboard
                                                  ?.rentaFija.usd) ??
                                          '',
                                      porcentaje: (moneda == TipoMoneda.pen
                                              ? dashboardState.dataDashboard
                                                  ?.rentaFija.porcentajeSoles
                                              : dashboardState
                                                  .dataDashboard
                                                  ?.rentaFija
                                                  .porcentajeDolares) ??
                                          '',
                                      location: '/renta-fija',
                                      // location: '/dashboard',
                                      icon: 'assets/icons/coins_hand.svg',
                                    ),
                                    CardDashboardWeb(
                                      title: 'Acciones',
                                      valor: (moneda == TipoMoneda.pen
                                              ? dashboardState
                                                  .dataDashboard?.acciones.sol
                                              : dashboardState.dataDashboard
                                                  ?.acciones.usd) ??
                                          '',
                                      porcentaje: (moneda == TipoMoneda.pen
                                              ? dashboardState.dataDashboard
                                                  ?.acciones.porcentajeSoles
                                              : dashboardState
                                                  .dataDashboard
                                                  ?.acciones
                                                  .porcentajeDolares) ??
                                          '',
                                      //location: '/dashboard',
                                      location: '/acciones',
                                      icon: 'assets/icons/bar_chart.svg',
                                    ),
                                    CardDashboardWeb(
                                      title: 'Reporte\nacreedor',
                                      valor: (moneda == TipoMoneda.pen
                                              ? dashboardState.dataDashboard
                                                  ?.montoAcreedor.sol
                                              : dashboardState.dataDashboard
                                                  ?.montoAcreedor.usd) ??
                                          '',
                                      porcentaje: (moneda == TipoMoneda.pen
                                              ? dashboardState
                                                  .dataDashboard
                                                  ?.montoAcreedor
                                                  .porcentajeSoles
                                              : dashboardState
                                                  .dataDashboard
                                                  ?.montoAcreedor
                                                  .porcentajeDolares) ??
                                          '',
                                      location: '/acreedor',
                                      //location: '/dashboard',
                                      icon: 'assets/icons/coins_stacked.svg',
                                    ),
                                    CardDashboardWeb(
                                      title: 'Reporte\ndeudor',
                                      valor: (moneda == TipoMoneda.pen
                                              ? dashboardState.dataDashboard
                                                  ?.montoDeudor.sol
                                              : dashboardState.dataDashboard
                                                  ?.montoDeudor.usd) ??
                                          '',
                                      porcentaje: (moneda == TipoMoneda.pen
                                              ? dashboardState.dataDashboard
                                                  ?.montoDeudor.porcentajeSoles
                                              : dashboardState
                                                  .dataDashboard
                                                  ?.montoDeudor
                                                  .porcentajeDolares) ??
                                          '',
                                      location: '/deudor',
                                      //location: '/dashboard',
                                      icon: 'assets/icons/trend_down.svg',
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
