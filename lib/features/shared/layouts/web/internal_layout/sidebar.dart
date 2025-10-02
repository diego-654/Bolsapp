import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/shared/constants/constants.dart';
import 'package:sab_bolsapp/features/shared/layouts/web/internal_layout/button_sidebar.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class SideBarWeb extends ConsumerWidget {
  const SideBarWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final route = GoRouterState.of(context).uri.toString();

    return Container(
      width: widthSidebarWeb,
      color: isDarkMode ? AppColors.cardDark : AppColors.white,
      padding: const EdgeInsets.only(
        top: 40,
        right: 14,
        bottom: 40,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ButtonSidebar(
            opcion: 'Inicio',
            isActive: [
              '/dashboard',
              '/fondos',
              '/polizas',
              '/mis-cuentas',
              '/mi-cuenta-soles',
              '/mi-cuenta-dolares',
              '/estados-cuenta',
              '/acciones',
              '/deudor',
              '/acreedor',
              '/renta-fija',
            ].contains(route),
            onPressed: () {
              context.go('/dashboard');
            },
            pathIcon: 'assets/icons/home-line.svg',
          ),
          const SizedBox(
            height: 10,
          ),

          // const SizedBox(
          //   height: 10,
          // ),
          // ButtonSidebar(
          //   opcion: 'Cambix',
          //   isActive: false,
          //   onPressed: () {},
          //   pathIcon: 'assets/icons/sidebar-cambix.svg',
          //   colorIcon: false,
          // ),
          // const SizedBox(
          //   height: 10,
          // ),
          // ButtonSidebar(
          //   opcion: 'Ordenes \nno inmediatas',
          //   isActive: route.contains('/ord-no-inme'),
          //   onPressed: () {
          //     context.go('/ord-no-inme/buscador');
          //   },
          //   pathIcon: 'assets/icons/line_chart_up_03.svg',
          // ),
          ButtonSidebar(
            opcion: 'Situación de\nordenes',
            isActive:
                ['/orden-renta-fija', '/orden-renta-variable'].contains(route),
            onPressed: () {
              context.go('/orden-renta-fija');
            },
            pathIcon: 'assets/icons/list.svg',
          ),
          const SizedBox(
            height: 10,
          ),
          ButtonSidebar(
            opcion: 'Bolsapp',
            isActive: false,
            onPressed: () async {
              ref.read(portafolioProvider.notifier).redirectBolsapp();
            },
            pathIcon: 'assets/icons/sidebar-bolsapp.svg',
          ),
          // const SizedBox(
          //   height: 10,
          // ),
          // ButtonSidebar(
          //   opcion: 'Transferencias\nno inmediatas',
          //   isActive: route == '/Transferenciasno inmediatas',
          //   onPressed: () {},
          //   pathIcon: 'assets/icons/coins-swap-02.svg',
          // ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: SizedBox(
              height: 49,
              child: TextButton(
                onPressed: () {
                  AuthService.logout();
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/log-out.svg',
                      width: 20,
                      height: 20,
                      colorFilter: ColorFilter.mode(
                        isDarkMode ? AppColors.white : AppColors.ctaC500,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    Expanded(
                      child: Text(
                        'Cerrar sesión',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: isDarkMode
                              ? AppColors.white
                              : AppColors.appBarDark,
                          height: 15.6 / 13,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
