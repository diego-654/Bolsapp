import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/providers/dashboard_provider.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

const double heightInfoDashboard = 500;
const double widthInfoDashboard = 420;

class InfoDashboardWeb extends ConsumerWidget {
  const InfoDashboardWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final dashboardState = ref.watch(dashboardProvider);
    final moneda = ref.watch(monedaProvider).tipoMoneda;

    return Container(
      padding: const EdgeInsets.only(
        top: 24,
        right: 24,
        left: 24,
        bottom: 52,
      ),
      width: widthInfoDashboard,
      height: heightInfoDashboard,
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: isDarkMode
            ? null
            : [
                BoxShadow(
                  color: const Color(0xFFB6B6D2).withOpacity(0.6),
                  blurRadius: 14,
                  spreadRadius: 0,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 30,
            ),
            decoration: BoxDecoration(
              color: isDarkMode ? AppColors.cardDark : AppColors.casiBlanco2,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.secundariosSec03),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Mi posición actual',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 24 / 20,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(
                  height: 8.5,
                ),
                Text(
                  (moneda == TipoMoneda.pen
                          ? dashboardState.dataDashboard?.totalSoles
                          : dashboardState.dataDashboard?.totalDolares) ??
                      '',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    color: isDarkMode ? Colors.white : AppColors.primarioOtro,
                    height: 40.8 / 34,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 32,
          ),
          Text(
            'Mis inversiones',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: isDarkMode
                  ? AppColors.grisesLightgray05
                  : AppColors.primario300,
              height: 19.2 / 16,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            (moneda == TipoMoneda.pen
                    ? dashboardState.dataDashboard?.inversiones.sol
                    : dashboardState.dataDashboard?.inversiones.usd) ??
                '',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: isDarkMode ? Colors.white : AppColors.primario300,
              height: 24 / 20,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
          const Divider(
            color: AppColors.primarioLight,
            height: 32,
          ),
          Text(
            'Saldo disponible',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isDarkMode
                  ? AppColors.grisesLightgray05
                  : AppColors.primario300,
              height: 16.8 / 14,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            (moneda == TipoMoneda.pen
                    ? dashboardState.dataDashboard?.saldoDisponible.sol
                    : dashboardState.dataDashboard?.saldoDisponible.usd) ??
                '',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: isDarkMode ? Colors.white : AppColors.primario300,
              height: 24 / 20,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
          const SizedBox(
            height: 52,
          ),
          Center(
            child: SizedBox(
              height: 54,
              width: 223,
              child: TextButton(
                onPressed: () {
                  context.go('/estado-cuenta');
                },
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.ctaC300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Estado de cuenta',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                          height: 1,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(
                        width: 18,
                      ),
                      SvgPicture.asset(
                        'assets/icons/arrow_right.svg',
                        height: 24,
                        width: 24,
                        colorFilter: const ColorFilter.mode(
                          AppColors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
