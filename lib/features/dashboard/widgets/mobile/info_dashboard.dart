import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/providers/dashboard_provider.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_moneda.dart';

class InfoDashboard extends ConsumerStatefulWidget {
  const InfoDashboard({
    super.key,
  });

  @override
  InfoDashboardState createState() => InfoDashboardState();
}

class InfoDashboardState extends ConsumerState<InfoDashboard> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final dashboardState = ref.watch(dashboardProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final moneda = ref.watch(monedaProvider).tipoMoneda;
    final Portafolio? portafolio = ref.watch(portafolioProvider).portafolio;

    String locationIcon;
    if (portafolio?.portafolio.trim() == "Portafolio Individual") {
      locationIcon = 'assets/icons/user_03.svg';
    } else if (portafolio?.portafolio.trim() == "Portafolio Empresa") {
      locationIcon = 'assets/icons/building-06.svg';
    } else {
      locationIcon = 'assets/icons/users-01.svg';
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 18,
      ),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? AppColors.primariosDarkPri4
                  : AppColors.casiBlanco2,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 39,
                  height: 38,
                  decoration: BoxDecoration(
                    color: isDarkMode ? AppColors.cardDark : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      locationIcon,
                      height: 24,
                      width: 24,
                      colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.casiBlanco2
                            : AppColors.primario300,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        portafolio?.nombreCuenta ?? '',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 21.6 / 18,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(
                        height: 1.5,
                      ),
                      Text(
                        portafolio?.portafolio ?? '',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                ButtonSession(
                  colorBackground:
                      isDarkMode ? Colors.white : AppColors.primario300,
                  textButton: 'Editar',
                  functionButton: () {
                    context.go('/portafolio-dashboard');
                  },
                  height: 32,
                  width: 72,
                  borderRadius: 15,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  colorText: isDarkMode ? AppColors.primario300 : Colors.white,
                )
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cod. Portafolio:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 1.2,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  //cambio codCliente por CodSab
                  Text(
                    portafolio?.codigoSab.toString() ?? '',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 1.2,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    'Portafolio en:',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 1,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    width: 7,
                  ),
                  SwitchMoneda(
                    onChange: () {},
                  ),
                ],
              )
            ],
          ),
          const SizedBox(
            height: 16,
          ),
          const Divider(
            height: 1,
            color: AppColors.primarioLight,
          ),
          const SizedBox(
            height: 16,
          ),
          Text(
            'Mi posición actual',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: isDarkMode ? Colors.white : AppColors.primario300,
              height: 19.2 / 16,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
          const SizedBox(
            height: 12,
          ),
          Text(
            (moneda == TipoMoneda.pen
                    ? dashboardState.dataDashboard?.totalSoles
                    : dashboardState.dataDashboard?.totalDolares) ??
                '',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: isDarkMode ? Colors.white : AppColors.primarioOtro,
              height: 40 / 32,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
          const SizedBox(
            height: 12,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mis inversiones',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode
                          ? AppColors.grisesLightgray05
                          : AppColors.primarioLight,
                      height: 16.8 / 14,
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
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                width: 22,
              ),
              Container(
                height: 44,
                width: 1,
                color: AppColors.primarioLight,
              ),
              const SizedBox(
                width: 24,
              ),
              Column(
                children: [
                  Text(
                    'Saldo disponible',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode
                          ? AppColors.grisesLightgray05
                          : AppColors.primarioLight,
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
                            : dashboardState
                                .dataDashboard?.saldoDisponible.usd) ??
                        '',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(
            height: 24,
          ),
          SizedBox(
            height: 54,
            width: 223,
            child: TextButton(
              onPressed: () {
                AppRouter.push('/estado-cuenta');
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
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
}
