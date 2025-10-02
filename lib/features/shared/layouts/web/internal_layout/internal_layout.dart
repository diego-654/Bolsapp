import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_web.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/shared/layouts/web/internal_layout/navbar.dart';
import 'package:sab_bolsapp/features/shared/layouts/web/internal_layout/sidebar.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InternalLayout extends ConsumerStatefulWidget {
  const InternalLayout({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  InternalLayoutState createState() => InternalLayoutState();
}

class InternalLayoutState extends ConsumerState<InternalLayout> {
  bool menuUserVisibility = false;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    final List<_MenuUser> menuUser = [
      const _MenuUser(
        icon: 'assets/icons/log-out.svg',
        text: 'Cerrar sesión',
        suffixIcon: '',
        url: '/cerrar-sesion',
      ),
    ];

    return Scaffold(
      body: Column(
        children: [
          NavbarWeb(
            function: () {
              setState(() {
                menuUserVisibility = !menuUserVisibility;
              });
            },
          ),
          Expanded(
            child: Row(
              children: [
                const SideBarWeb(),
                Expanded(
                  child: Stack(children: [
                    widget.navigationShell,
                    Visibility(
                      visible: menuUserVisibility,
                      child: Positioned(
                        right: 0,
                        top: 0,
                        child: TapRegion(
                          onTapOutside: (event) {
                            if (menuUserVisibility) {
                              setState(() {
                                menuUserVisibility = false;
                              });
                            }
                          },
                          child: Container(
                            width: 269,
                            decoration: BoxDecoration(
                              color: isDarkMode
                                  ? AppColors.cardDark
                                  : AppColors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  offset: const Offset(-6, 4),
                                  blurRadius: 14,
                                ),
                              ],
                            ),
                            child: CustomScrollView(
                              shrinkWrap: true,
                              slivers: [
                                SliverPadding(
                                  padding: const EdgeInsets.only(
                                    top: 19,
                                    left: 14,
                                    right: 14,
                                    bottom: 30,
                                  ),
                                  sliver: SliverList.separated(
                                    itemBuilder: (context, index) {
                                      return _SidebarMenuUser(
                                        menuUser: menuUser[index],
                                        onPressed: () {
                                          setState(() {
                                            menuUserVisibility = false;
                                          });
                                          if (menuUser[index].url ==
                                              '/cerrar-sesion') {
                                            AuthService.logout();
                                          } else {
                                            routerWeb.go(menuUser[index].url);
                                          }
                                        },
                                      );
                                    },
                                    itemCount: menuUser.length,
                                    separatorBuilder: (context, index) {
                                      return const SizedBox(
                                        height: 5,
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ]),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _MenuUser {
  const _MenuUser({
    required this.icon,
    required this.text,
    required this.suffixIcon,
    required this.url,
  });

  final String icon;
  final String text;
  final String suffixIcon;
  final String url;
}

class _SidebarMenuUser extends ConsumerWidget {
  const _SidebarMenuUser({
    required this.menuUser,
    required this.onPressed,
  });

  final _MenuUser menuUser;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return SizedBox(
      height: 49,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              menuUser.icon,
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
                menuUser.text,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode ? AppColors.white : AppColors.appBarDark,
                  height: 15.6 / 13,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            if (menuUser.suffixIcon != '')
              SvgPicture.asset(
                menuUser.suffixIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                  AppColors.appBarDark,
                  BlendMode.srcIn,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
