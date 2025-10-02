import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';

class TabsBolsapp extends StatefulWidget {
  const TabsBolsapp({super.key});

  @override
  State<TabsBolsapp> createState() => _TabsBolsappState();
}

class _TabsBolsappState extends State<TabsBolsapp> {
  final List<String> pageRoutes = [
    '/bolsapp-home',
    '/bolsapp-negociacion',
    '/bolsapp-portafolio',
    '/bolsapp-favoritos'
  ];

  @override
  Widget build(BuildContext context) {
    final route = GoRouterState.of(context).uri;

    int currentIndex =
        pageRoutes.indexWhere((r) => route.toString().contains(r));
    currentIndex = currentIndex == -1 ? 0 : currentIndex;
    return SizedBox(
      height: 84 + MediaQuery.of(context).padding.bottom,
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.appBarDark,
        onTap: (value) {
          context.go(pageRoutes[value]);
        },
        currentIndex: currentIndex,
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          height: 14.4 / 12,
          leadingDistribution: TextLeadingDistribution.even,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          height: 14.4 / 12,
          leadingDistribution: TextLeadingDistribution.even,
        ),
        selectedItemColor: AppColors.tabsBolsapp,
        unselectedItemColor: AppColors.textNoSeleccionado,
        items: [
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(
                'assets/icons/home-line.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 0
                      ? AppColors.tabsBolsapp
                      : AppColors.textNoSeleccionado,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(
                'assets/icons/line-chart-up-02.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 1
                      ? AppColors.tabsBolsapp
                      : AppColors.textNoSeleccionado,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Negociación',
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(
                'assets/icons/pie-chart-01.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 2
                      ? AppColors.tabsBolsapp
                      : AppColors.textNoSeleccionado,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Portafolio',
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(
                'assets/icons/heart.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 3
                      ? AppColors.tabsBolsapp
                      : AppColors.textNoSeleccionado,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Favoritos',
          ),
        ],
      ),
    );
  }
}
