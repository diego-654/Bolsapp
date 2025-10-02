import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/confirmacion_salir_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class TabsCambipoint extends ConsumerStatefulWidget {
  const TabsCambipoint({super.key});

  @override
  TabsCambipointState createState() => TabsCambipointState();
}

class TabsCambipointState extends ConsumerState<TabsCambipoint> {
  final List<String> pageRoutes = [
    '/cambipoint-cambiar',
    '/cambipoint-operaciones',
    '/cambipoint-favoritos',
  ];
  // '/cambipoint-ctas-bancarias',

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final route = GoRouterState.of(context).uri;
    final cambipointCambiarState = ref.watch(cambipointCambiarProvider);

    int currentIndex =
        pageRoutes.indexWhere((r) => route.toString().contains(r));
    currentIndex = currentIndex == -1 ? 0 : currentIndex;

    return Container(
      height: 94 + MediaQuery.of(context).padding.bottom,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            spreadRadius: 3.5,
            blurRadius: 18,
            offset: const Offset(0, -4), // changes position of shadow
          ),
        ],
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: isDarkMode ? AppColors.greenBackground3 : Colors.white,
        onTap: (value) async {
          if (currentIndex == value) return;
          if (cambipointCambiarState.operacionEnProceso) {
            await showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => ConfirmacionSalirDialog(
                tapUrl: pageRoutes[value],
              ),
            );
          } else {
            context.go(pageRoutes[value]);
          }
          if (value != 0 &&
              currentIndex == 0 &&
              !cambipointCambiarState.operacionEnProceso) {
            ref
                .read(cambipointCambiarProvider.notifier)
                .disconnectWebSocket();

            print('Disconnect Cambipoint Cambiar WebSocket');
          }
          if (value != 1 &&
              currentIndex == 1 &&
              !cambipointCambiarState.operacionEnProceso) {
            await ref
                .read(cambipointOperacionesProvider.notifier)
                .disconnectWebSocket();
            print('Disconnect Cambipoint Operaciones WebSocket');
          }

          // if(value == 2 && currentIndex == 0) {
          //   await ref
          //       .read(cambipointCambiarProvider.notifier)
          //       .disconnectWebSocket();

          //   print('Disconnect Cambipoint Cambiar WebSocket');
          // }

          // if(value == 2 && currentIndex == 1) {
          //   await ref
          //       .read(cambipointOperacionesProvider.notifier)
          //       .disconnectWebSocket();
          //   print('Disconnect Cambipoint Operaciones WebSocket');
          // }

          print('Current index: $currentIndex, value: $value');
        },
        currentIndex: currentIndex,
        selectedLabelStyle: TextStyle(
          fontSize: 12,
          fontFamily: 'Inter',
          fontWeight: isDarkMode ? FontWeight.w400 : FontWeight.w500,
          height: 14.4 / 12,
          leadingDistribution: TextLeadingDistribution.even,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w400,
          height: 14.4 / 12,
          leadingDistribution: TextLeadingDistribution.even,
        ),
        selectedItemColor:
            isDarkMode ? AppColors.white : AppColors.greenBackground2,
        unselectedItemColor: AppColors.green5,
        items: [
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(
                currentIndex == 0
                    ? 'assets/icons/tabs/coins-swap-03.svg'
                    : 'assets/icons/tabs/coins-swap-02.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 0 ? AppColors.green1 : AppColors.green5,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Cambiar',
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(
                currentIndex == 1
                    ? 'assets/icons/tabs/file-search-03.svg'
                    : 'assets/icons/tabs/file-search-02.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 1 ? AppColors.green1 : AppColors.green5,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Operaciones',
          ),
          // BottomNavigationBarItem(
          //   icon: Padding(
          //     padding: const EdgeInsets.only(bottom: 10),
          //     child: Opacity(
          //       opacity: 0.5,
          //       child: SvgPicture.asset(
          //         currentIndex == 2
          //             ? 'assets/icons/tabs/bank-03.svg'
          //             : 'assets/icons/tabs/bank-02.svg',
          //         height: 24,
          //         width: 24,
          //         colorFilter: ColorFilter.mode(
          //           currentIndex == 2 ? AppColors.green1 : AppColors.green5,
          //           BlendMode.srcIn,
          //         ),
          //       ),
          //     ),
          //   ),
          //   label: 'Ctas. Bancarias',
          // ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(
                currentIndex == 2
                    ? 'assets/icons/tabs/heart-rounded-03.svg'
                    : 'assets/icons/tabs/heart-rounded-02.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  currentIndex == 2 ? AppColors.green1 : AppColors.green5,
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
