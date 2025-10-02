import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';

class LayoutHome extends StatefulWidget {
  const LayoutHome({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  State<LayoutHome> createState() => _LayoutHomeState();
}

class _LayoutHomeState extends State<LayoutHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomSheet: Tabs(
        navigationShell: widget.navigationShell,
      ),
      resizeToAvoidBottomInset: false,
      body: widget.navigationShell,
    );
  }
}

class Tabs extends StatefulWidget {
  const Tabs({
    super.key,
    required this.navigationShell,
  });
  final StatefulNavigationShell navigationShell;

  @override
  State<Tabs> createState() => _TabsState();
}

class _TabsState extends State<Tabs> {
  void _onTap(BuildContext context, int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final int currentIndex = widget.navigationShell.currentIndex;
    return SizedBox(
      height: 94 + MediaQuery.of(context).padding.bottom,
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.appBarDark,
        onTap: (value) {
          _onTap(context, value);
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
        selectedItemColor: Colors.white,
        unselectedItemColor: AppColors.grisesLightgray04,
        items: [
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(
                'assets/icons/tabs/inicio_home_icon.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 0
                      ? Colors.white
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
                'assets/icons/tabs/cuentas_home_icon.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 1
                      ? Colors.white
                      : AppColors.grisesLightgray04,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Mis cuentas',
          ),
          if (!kIsWeb)
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SvgPicture.asset(
                  'assets/icons/tabs/soporte_home_icon.svg',
                  height: 24,
                  width: 24,
                  colorFilter: ColorFilter.mode(
                    currentIndex == 2
                        ? Colors.white
                        : AppColors.grisesLightgray04,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              label: 'Soporte',
            ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(
                'assets/icons/tabs/menu_home_icon.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 3
                      ? Colors.white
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
