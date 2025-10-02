import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/providers/dashboard_provider.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';

class PortafoliosDesplegable extends ConsumerStatefulWidget {
  const PortafoliosDesplegable({super.key, required this.onChange});

  final Function onChange;

  @override
  PortafoliosDesplegableState createState() => PortafoliosDesplegableState();
}

class PortafoliosDesplegableState
    extends ConsumerState<PortafoliosDesplegable> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(portafolioProvider.notifier).initData();
      ref.read(portafolioProvider.notifier).getPortafolios();
    });
  }

  Portafolio? portafolio;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final currentWidth = MediaQuery.of(context).size.width;
    final portafoliosState = ref.watch(portafolioProvider);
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
      width: currentWidth - 32,
      constraints: const BoxConstraints(
        maxWidth: 395,
      ),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: const [
            BoxShadow(
              color: Color(0x61000000),
              blurRadius: 10.0,
              offset: Offset(0, 4),
              spreadRadius: 0.0,
            ),
          ],
          borderRadius: BorderRadius.circular(12),
        ),
        width: double.infinity,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 72.5,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: isDarkMode ? AppColors.cardDark : AppColors.white,
                  border: const Border(
                    bottom: BorderSide(
                        color: AppColors.textNoSeleccionado, width: 1.0),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: isDarkMode
                            ? AppColors.backgroundDark
                            : AppColors.casiBlanco2,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          locationIcon,
                          height: 25.28,
                          width: 25.28,
                          colorFilter: ColorFilter.mode(
                            isDarkMode
                                ? AppColors.secundariosSec104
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
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: isDarkMode
                                  ? AppColors.secundariosSec104
                                  : AppColors.primario300,
                              height: 19.2 / 16,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          Text(
                            '${portafolio?.portafolio} - Cod: ${portafolio?.codigoSab}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? AppColors.grisesLightgray05
                                  : AppColors.primario300,
                              height: 1.2,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: isDarkMode
                            ? AppColors.backgroundDark
                            : AppColors.primario300,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/icons/chevron_up.svg',
                          colorFilter: ColorFilter.mode(
                            isDarkMode
                                ? AppColors.neutrosInactivo
                                : AppColors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (portafoliosState.portafolios.length > 1) ...[
                Container(
                  height: 63,
                  color: isDarkMode
                      ? AppColors.primariosDarkPri3
                      : AppColors.neutrosNEU00,
                  width: double.infinity,
                  child: Center(
                    child: Text(
                      'Tus otros portafolios',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                ),
                Container(
                  height: 1,
                  color: isDarkMode
                      ? AppColors.textNoSeleccionado
                      : AppColors.plomo9,
                ),
                ListView.separated(
                  padding: const EdgeInsets.all(0),
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  itemCount: portafoliosState.portafolios.length,
                  separatorBuilder: (context, index) {
                    return Container(
                      height: 1,
                      color: Colors.transparent,
                    );
                  },
                  itemBuilder: (context, index) {
                    String locationIcon;

                    if (portafoliosState.portafolios[index].portafolio.trim() ==
                        "Portafolio Individual") {
                      locationIcon = 'assets/icons/user_03.svg';
                    } else if (portafoliosState.portafolios[index].portafolio
                            .trim() ==
                        "Portafolio Empresa") {
                      locationIcon = 'assets/icons/building-06.svg';
                    } else {
                      locationIcon = 'assets/icons/users-01.svg';
                    }

                    if (portafolio?.codigoSab !=
                        portafoliosState.portafolios[index].codigoSab) {
                      return InkWell(
                        onTap: () async {
                          await PortafoliosService().setPortafolio(
                              portafolio: portafoliosState.portafolios[index]);
                          await ref
                              .read(portafolioProvider.notifier)
                              .changePortafolio(
                                  portafoliosState.portafolios[index]);
                          widget.onChange();
                          ref.read(dashboardProvider.notifier).initData();
                          await ref
                              .read(dashboardProvider.notifier)
                              .getDashboard();
                          AppRouter.go('/dashboard');
                        },
                        child: Container(
                          height: 72.5,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: isDarkMode
                                ? AppColors.cardDark
                                : AppColors.white,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: isDarkMode
                                      ? AppColors.backgroundDark
                                      : AppColors.casiBlanco2,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    locationIcon,
                                    height: 25.28,
                                    width: 25.28,
                                    colorFilter: ColorFilter.mode(
                                      isDarkMode
                                          ? AppColors.secundariosSec104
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
                                      portafoliosState
                                          .portafolios[index].nombreCuenta,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: isDarkMode
                                            ? AppColors.white
                                            : AppColors.primario300,
                                        height: 19.2 / 16,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 6,
                                    ),
                                    Text(
                                      '${portafoliosState.portafolios[index].portafolio} - Cod: ${portafoliosState.portafolios[index].codigoSab}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode
                                            ? AppColors.grisesLightgray05
                                            : AppColors.primario300,
                                        height: 1.2,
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
                      );
                    } else {
                      return Container();
                    }
                  },
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}
