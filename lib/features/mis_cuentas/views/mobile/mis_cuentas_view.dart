import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/providers/dashboard_provider.dart';
import 'package:sab_bolsapp/features/mis_cuentas/provider/mis_cuentas_provider.dart';
import 'package:sab_bolsapp/features/mis_cuentas/screens/mis_cuentas_screen.dart';
import 'package:sab_bolsapp/features/mis_cuentas/widgets/mobile/card_cuenta.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class MisCuentasMobileView extends ConsumerStatefulWidget {
  const MisCuentasMobileView({
    super.key,
    required this.routeType,
  });

  final MisCuentasRouteType routeType;

  @override
  MisCuentasMobileViewState createState() => MisCuentasMobileViewState();
}

class MisCuentasMobileViewState extends ConsumerState<MisCuentasMobileView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final dashboardState = ref.watch(dashboardProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go(widget.routeType == MisCuentasRouteType.dashboard
            ? '/dashboard'
            : '/home');
      },
      child: Scaffold(
        appBar: CustomMenuBar(
          onBack: () {
            context.go(widget.routeType == MisCuentasRouteType.dashboard
                ? '/dashboard'
                : '/home');
          },
          text: 'Mis cuentas',
        ),
        body: Container(
          color:
              isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.only(
                    left: 33,
                    right: 33,
                    top: 28,
                    bottom: 40,
                  ),
                  child: Column(
                    children: [
                      CardCuentaMobile(
                        title: 'Cuenta en Soles',
                        icon: 'assets/icons/soles_icon.svg',
                        valor:
                            dashboardState.dataDashboard?.cuentaCorriente.sol ??
                                '',
                        onPressed: () {
                          ref.read(cuentaProvider.notifier).changePreviusScreen(
                              widget.routeType == MisCuentasRouteType.dashboard
                                  ? PreviousScreen.misCuentasDashboard
                                  : PreviousScreen.misCuentasHome);
                          AppRouter.push('/mi-cuenta-soles');
                        },
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      CardCuentaMobile(
                        title: 'Cuenta en Dólares',
                        icon: 'assets/icons/currency_dollar.svg',
                        valor:
                            dashboardState.dataDashboard?.cuentaCorriente.usd ??
                                '',
                        onPressed: () {
                          ref.read(cuentaProvider.notifier).changePreviusScreen(
                              widget.routeType == MisCuentasRouteType.dashboard
                                  ? PreviousScreen.misCuentasDashboard
                                  : PreviousScreen.misCuentasHome);
                          AppRouter.push('/mi-cuenta-dolares');
                        },
                      ),
                    ],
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
