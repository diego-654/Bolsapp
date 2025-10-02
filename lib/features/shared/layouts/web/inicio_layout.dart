import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/layouts/web/animated_tooltip.dart';
import 'package:sab_bolsapp/features/shared/layouts/web/item_menu.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/services/tooltip_service.dart';

class InicioLayoutWeb extends ConsumerStatefulWidget {
  const InicioLayoutWeb({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  InicioLayoutWebState createState() => InicioLayoutWebState();
}

class InicioLayoutWebState extends ConsumerState<InicioLayoutWeb> {
  bool tooltip = false;

  @override
  void initState() {
    super.initState();
    getTooltip();
  }

  getTooltip() async {
    final tooltipStorage = await TooltipService().getTooltip();

    setState(() {
      tooltip = tooltipStorage;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: isDarkMode ? AppColors.backgroundDark : AppColors.white,
          height: 50,
          alignment: Alignment.centerLeft,
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 672,
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 160,
                  child: ItemMenu(
                    activeRoutes: const [
                      '/dashboard',
                      '/estado-cuenta',
                      '/fondos',
                      '/acciones',
                      '/deudor',
                      '/acreedor',
                      '/renta-fija',
                      '/cuenta-soles-dashboard',
                      '/cuenta-dolares-dashboard'
                    ],
                    onPress: () {
                      context.go('/dashboard');
                    },
                    label: 'Dashboard',
                  ),
                ),
                Expanded(
                  flex: 166,
                  child: ItemMenu(
                    activeRoutes: const [
                      '/mis-cuentas',
                      '/mi-cuenta-soles',
                      '/mi-cuenta-dolares',
                    ],
                    onPress: () {
                      context.go('/mis-cuentas');
                    },
                    label: 'Mis cuentas',
                  ),
                ),
                if (tooltip)
                  Expanded(
                    flex: 213 + 133,
                    child: AnimatedTooltip(
                      theme: ThemeData.light(),
                      content: const ContainerTooltip(),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 213,
                            child: ItemMenu(
                              activeRoutes: const ['/estados-cuenta'],
                              onPress: () {
                                context.go('/estados-cuenta');
                              },
                              label: 'Estados de cuenta',
                            ),
                          ),
                          Expanded(
                            flex: 133,
                            child: ItemMenu(
                              activeRoutes: const ['/polizas'],
                              onPress: () {
                                context.go('/polizas');
                              },
                              label: 'Pólizas',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (!tooltip)
                  Expanded(
                    flex: 213 + 133,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 213,
                          child: ItemMenu(
                            activeRoutes: const ['/estados-cuenta'],
                            onPress: () {
                              context.go('/estados-cuenta');
                            },
                            label: 'Estados de cuenta',
                          ),
                        ),
                        Expanded(
                          flex: 133,
                          child: ItemMenu(
                            activeRoutes: const ['/polizas'],
                            onPress: () {
                              context.go('/polizas');
                            },
                            label: 'Pólizas',
                          ),
                        ),
                      ],
                    ),
                  )
              ],
            ),
          ),
        ),
        Expanded(child: widget.child)
      ],
    );
  }
}

class ContainerTooltip extends ConsumerWidget {
  const ContainerTooltip({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      color: isDarkMode ? AppColors.primariosDarkPri3 : AppColors.casiBlanco2,
      height: 290,
      width: 500,
      child: Column(
        children: [
          const SizedBox(
            height: 15,
          ),
          Text(
            'Descargar tu información importante',
            style: TextStyle(
              height: 21.6 / 18,
              fontWeight: FontWeight.w700,
              color: isDarkMode ? AppColors.white : AppColors.primario300,
              fontSize: 18,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Container(
            height: 97.5,
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: isDarkMode ? AppColors.cardDark : AppColors.white,
                borderRadius: BorderRadius.circular(12)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: isDarkMode
                        ? AppColors.backgroundDark
                        : AppColors.casiBlanco2,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/file-02.svg',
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
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Estados de cuenta',
                      style: TextStyle(
                          height: 21.6 / 18,
                          fontWeight: FontWeight.w500,
                          color: isDarkMode
                              ? AppColors.white
                              : AppColors.primario300,
                          fontSize: 18),
                    ),
                    Text(
                      'Descarga tus estados de cuenta mensuales o de los últimos 12 meses.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: isDarkMode
                            ? AppColors.grisesLightgray05
                            : AppColors.grisColor,
                        height: 14.4 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Container(
            height: 97.5,
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isDarkMode ? AppColors.cardDark : AppColors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: isDarkMode
                        ? AppColors.backgroundDark
                        : AppColors.casiBlanco2,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/award-03.svg',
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
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Pólizas',
                      style: TextStyle(
                          height: 21.6 / 18,
                          fontWeight: FontWeight.w500,
                          color: isDarkMode
                              ? AppColors.white
                              : AppColors.primario300,
                          fontSize: 18),
                    ),
                    Text(
                      'Descarga los comprobantes de tus operaciones en el mercado público.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: isDarkMode
                            ? AppColors.grisesLightgray05
                            : AppColors.grisColor,
                        height: 14.4 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
