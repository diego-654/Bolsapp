import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class MenuItem {
  final String text;
  final String primerIcon;
  final void Function() onTap;

  MenuItem({
    required this.text,
    required this.primerIcon,
    required this.onTap,
  });
}

class MenuScreen extends ConsumerStatefulWidget {
  const MenuScreen({super.key});

  @override
  MenuScreenState createState() => MenuScreenState();
}

class MenuScreenState extends ConsumerState<MenuScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final route = GoRouterState.of(context).uri;

    final List<MenuItem> menuItems = [
      if (!kIsWeb)
        MenuItem(
          text: 'Mi Perfil',
          primerIcon: 'assets/icons/perfil/user_perfil.svg',
          onTap: () {
            context.push('/perfil');
          },
        ),
      // MenuItem(
      //   text: 'Ingreso de ordenes no inmediatas',
      //   primerIcon: 'assets/icons/perfil/line_chart_up.svg',
      //   onTap: () {
      //     AppRouter.push('/ord-no-inme/term-cond');
      //   },
      // ),
      MenuItem(
        text: 'Situación de órdenes',
        primerIcon: 'assets/icons/perfil/list.svg',
        onTap: () {
          AppRouter.push('/situacion-ordenes');
        },
      ),
      MenuItem(
        text: 'Estados de cuenta',
        primerIcon: 'assets/icons/perfil/file_02.svg',
        onTap: () {
          AppRouter.push('/estados-cuenta');
        },
      ),
      MenuItem(
        text: 'Pólizas',
        primerIcon: 'assets/icons/perfil/award_03.svg',
        onTap: () {
          AppRouter.push('/polizas');
        },
      ),
      // MenuItem(
      //   text: 'Transferencias no inmediatas',
      //   primerIcon: 'assets/icons/perfil/coins_swap_02.svg',
      //   onTap: () {},
      // ),
      if (kIsWeb)
        MenuItem(
          text: 'Cerrar sesión',
          primerIcon: 'assets/icons/perfil/cerrar_perfil.svg',
          onTap: () {
            AuthService.logout();
          },
        ),
    ];

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        route.toString().contains('dashboard')
            ? context.go('/dashboard')
            : context.go('/home');
      },
      child: Scaffold(
        appBar: CustomMenuBar(
          onBack: () {
            context.go(route.toString().contains('dashboard')
                ? '/dashboard'
                : '/home');
          },
          text: 'Menu',
        ),
        backgroundColor:
            isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                height: 20,
              ),
            ),
            SliverList.builder(
              itemBuilder: (context, index) {
                final menuItem = menuItems[index];
                return _ItemPerfil(
                  text: menuItem.text,
                  primerIcon: menuItem.primerIcon,
                  onTap: menuItem.onTap,
                );
              },
              itemCount: menuItems.length,
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemPerfil extends ConsumerWidget {
  const _ItemPerfil({
    required this.text,
    required this.primerIcon,
    required this.onTap,
  });

  final String text;
  final String primerIcon;
  final Function onTap;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    return SizedBox(
      height: 74,
      child: TextButton(
        onPressed: () {
          onTap();
        },
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 25,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: isDarkMode
                    ? AppColors.backgroundDark
                    : AppColors.casiBlanco2,
              ),
              child: Center(
                child: SvgPicture.asset(
                  primerIcon,
                  height: 24,
                  width: 24,
                  colorFilter: ColorFilter.mode(
                    isDarkMode
                        ? AppColors.secundariosSec08
                        : AppColors.primario300,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            const SizedBox(
              width: 12,
            ),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 19.2 / 16,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
            const SizedBox(
              width: 16,
            ),
            SvgPicture.asset(
              'assets/icons/arrow_right.svg',
              height: 24,
              width: 24,
            ),
          ],
        ),
      ),
    );
  }
}
