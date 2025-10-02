import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';

class TabsDashboard extends StatefulWidget {
  const TabsDashboard({super.key});

  @override
  State<TabsDashboard> createState() => _TabsDashboardState();
}

class _TabsDashboardState extends State<TabsDashboard> {
  final List<String> pageRoutes = [
    '/dashboard',
    '/mis-cuentas',
    '/portafolio-dashboard',
    '/menu-dashboard'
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
        selectedItemColor: AppColors.secundariosSec03,
        unselectedItemColor: AppColors.grisesLightgray04,
        items: [
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(
                'assets/icons/tabs/inicio.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 0
                      ? AppColors.secundariosSec03
                      : AppColors.grisesLightgray04,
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
                'assets/icons/tabs/movimientos.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 1
                      ? AppColors.secundariosSec03
                      : AppColors.grisesLightgray04,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Mis cuentas',
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(
                'assets/icons/tabs/soporte.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 2
                      ? AppColors.secundariosSec03
                      : AppColors.grisesLightgray04,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Portafolios',
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(
                'assets/icons/tabs/menu-01.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 3
                      ? AppColors.secundariosSec03
                      : AppColors.grisesLightgray04,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Menú',
          ),
        ],
      ),
    );
  }
}
