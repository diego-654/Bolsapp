import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/providers/dashboard_provider.dart';
import 'package:sab_bolsapp/features/mis_cuentas/widgets/web/card_cuenta.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class MisCuentasWebView extends ConsumerStatefulWidget {
  const MisCuentasWebView({super.key});

  @override
  MisCuentasWebViewState createState() => MisCuentasWebViewState();
}

class MisCuentasWebViewState extends ConsumerState<MisCuentasWebView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final dashboardState = ref.watch(dashboardProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 54,
                    bottom: 40,
                  ),
                  constraints: const BoxConstraints(
                    maxWidth: 525,
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Ingresa para poder visualizar tus\núltimos movimientos realizados',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 19 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(
                        height: 54,
                      ),
                      CardCuentaWeb(
                        title: 'Cuenta en Soles',
                        icon: 'assets/icons/soles_icon.svg',
                        valor:
                            dashboardState.dataDashboard?.cuentaCorriente.sol ??
                                '',
                        onPressed: () {
                          context.go('/mi-cuenta-soles');
                        },
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      CardCuentaWeb(
                        title: 'Cuenta en Dólares',
                        icon: 'assets/icons/currency_dollar.svg',
                        valor:
                            dashboardState.dataDashboard?.cuentaCorriente.usd ??
                                '',
                        onPressed: () {
                          context.go('/mi-cuenta-dolares');
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
