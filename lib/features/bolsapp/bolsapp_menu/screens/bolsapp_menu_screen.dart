import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class BolsappMenuScreen extends ConsumerStatefulWidget {
  const BolsappMenuScreen({super.key});

  @override
  BolsappMenuScreenState createState() => BolsappMenuScreenState();
}

class BolsappMenuScreenState extends ConsumerState<BolsappMenuScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    final List<_MenuItem> menuItems = [
      _MenuItem(
        text: 'Cuenta',
        icon: 'assets/icons/perfil/user_perfil.svg',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 14),
            // TextButton(
            //   onPressed: () {
            //     context.push('/bolsapp-menu/resumen-diario');
            //   },
            //   style: TextButton.styleFrom(
            //     padding: const EdgeInsets.symmetric(
            //       vertical: 19,
            //     ),
            //     shape: const LinearBorder(),
            //   ),
            //   child: Row(
            //     children: [
            //       Container(
            //         constraints: const BoxConstraints(maxWidth: 267),
            //         child: Row(
            //           children: [
            //             Text(
            //               'Resumen diario',
            //               style: TextStyle(
            //                 fontSize: 16,
            //                 fontWeight: FontWeight.w400,
            //                 color: isDarkMode
            //                     ? Colors.white
            //                     : AppColors.primario300,
            //                 height: 19.2 / 16,
            //                 leadingDistribution: TextLeadingDistribution.even,
            //               ),
            //             ),
            //             const Spacer(),
            //             SvgPicture.asset(
            //               'assets/icons/chevron_right_icon.svg',
            //               colorFilter: ColorFilter.mode(
            //                 isDarkMode ? Colors.white : AppColors.primario300,
            //                 BlendMode.srcIn,
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //     ],
            //   ),
            // ),

            TextButton(
              onPressed: () {
                context.push('/bolsapp-menu/cuenta-seguridad');
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  vertical: 19,
                ),
                shape: const LinearBorder(),
              ),
              child: Row(
                children: [
                  Container(
                    constraints: const BoxConstraints(maxWidth: 267),
                    child: Row(
                      children: [
                        Text(
                          'Mi cuenta / Seguridad',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 19.2 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const Spacer(),
                        SvgPicture.asset(
                          'assets/icons/chevron_right_icon.svg',
                          colorFilter: ColorFilter.mode(
                            isDarkMode ? Colors.white : AppColors.primario300,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      _MenuItem(
        text: 'Reportes',
        icon: 'assets/icons/list.svg',
        onTap: () {
          context.push('/bolsapp-menu/reportes');
        },
      ),
      _MenuItem(
        text: 'Contratación',
        icon: 'assets/icons/line_chart_up_03.svg',
        onTap: () {
          context.push('/bolsapp-menu/contratacion');
        },
      ),
    ];

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Menú',
        onBack: () {
          context.pop();
        },
      ),
      body: Container(
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
          border: Border(
            top: BorderSide(
              color: isDarkMode ? Colors.transparent : AppColors.primarioLight,
              width: 1,
            ),
          ),
        ),
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: SizedBox(
                height: 14,
              ),
            ),
            SliverList.separated(
              separatorBuilder: (context, index) {
                return Container(
                  height: 0,
                );
              },
              itemBuilder: (context, index) {
                final menuItem = menuItems[index];
                return _MenuItemWidget(menuItem: menuItem);
              },
              itemCount: menuItems.length,
            )
          ],
        ),
      ),
    );
  }
}

class _MenuItemWidget extends ConsumerStatefulWidget {
  const _MenuItemWidget({
    required this.menuItem,
  });

  final _MenuItem menuItem;

  @override
  _MenuItemWidgetState createState() => _MenuItemWidgetState();
}

class _MenuItemWidgetState extends ConsumerState<_MenuItemWidget> {
  bool showChild = false;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextButton(
          onPressed: () {
            if (widget.menuItem.child != null) {
              setState(() {
                showChild = !showChild;
              });
              return;
            } else {
              if (widget.menuItem.onTap == null) return;
              widget.menuItem.onTap!();
            }
          },
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 0,
            ),
            shape: const LinearBorder(),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: 0.5,
                  color: AppColors.primarioLight,
                ),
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
                      widget.menuItem.icon,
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
                    widget.menuItem.text,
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
                Transform.rotate(
                  angle: 1.5708,
                  child: SvgPicture.asset(
                    'assets/icons/perfil/arrow_perfil.svg',
                    height: 24,
                    width: 24,
                    colorFilter: const ColorFilter.mode(
                      AppColors.coloresBolsapp01,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (showChild && widget.menuItem.child != null)
          Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 24,
            ),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: 0.5,
                  color: AppColors.primarioLight,
                ),
              ),
            ),
            child: widget.menuItem.child!,
          )
      ],
    );
  }
}

class _MenuItem {
  final String text;
  final String icon;
  final void Function()? onTap;
  final Widget? child;

  _MenuItem({
    required this.text,
    required this.icon,
    this.onTap,
    this.child,
  });
}
