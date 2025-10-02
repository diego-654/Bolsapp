import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/widget/app_bar_bolsapp.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class BolsappNegScreen extends ConsumerStatefulWidget {
  const BolsappNegScreen({super.key});

  @override
  BolsappNegScreenState createState() => BolsappNegScreenState();
}

class BolsappNegScreenState extends ConsumerState<BolsappNegScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/bolsapp-home');
      },
      child: Scaffold(
        appBar: const AppBarBolsapp(
          location: '/bolsapp-home',
        ),
        body: Container(
          decoration: BoxDecoration(
            color: isDarkMode
                ? AppColors.primariosDarkPri4
                : AppColors.casiBlanco2,
            border: isDarkMode
                ? null
                : const Border(
                    top: BorderSide(
                      color: AppColors.primarioLight,
                      width: 0.5,
                    ),
                  ),
          ),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 30.5,
                  ),
                  child: Column(
                    children: [
                      Text(
                          'Información de negociación\nde la acción en tiempo real.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 19.2 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          )),
                      const SizedBox(
                        height: 40.5,
                      ),
                      ItemNegociacion(
                        titulo: 'Compra y Venta BVL',
                        subtitulo: 'Compra y vende acciones',
                        function: () {
                          context.push(
                              '/bolsapp-compra-venta-local/buscador-local');
                        },
                        primerIcon: 'assets/icons/icon-flag-pe.svg',
                        originalIcon: true,
                      ),
                      const SizedBox(
                        height: 31,
                      ),
                      ItemNegociacion(
                        titulo: 'Compra y Venta Internacional',
                        subtitulo: 'Compra y vende acciones',
                        function: () {
                          ref
                              .read(bolsappNegProvider2.notifier)
                              .initDataBuscador();

                          context.push(
                              '/bolsapp-compra-venta-internacional/buscador-internacional');
                        },
                        primerIcon: 'assets/icons/icon-flag-us.svg',
                        originalIcon: true,
                      ),
                      const SizedBox(
                        height: 31,
                      ),
                      ItemNegociacion(
                        titulo: 'Órdenes vigentes',
                        subtitulo: 'Visualiza tus órdenes registradas',
                        function: () {
                          context.push('/ordenes-vig/local');
                        },
                        primerIcon: 'assets/icons/perfil/list.svg',
                      ),
                      const SizedBox(
                        height: 31,
                      ),
                      ItemNegociacion(
                        titulo: 'Historial de ordenes',
                        subtitulo: 'Visualiza tus ordenes históricas',
                        function: () {
                          context.push('/historico-ord');
                        },
                        primerIcon: 'assets/icons/perfil/list.svg',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ItemNegociacion extends ConsumerWidget {
  const ItemNegociacion({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.function,
    required this.primerIcon,
    this.originalIcon = false,
  });

  final String titulo;
  final String subtitulo;
  final String primerIcon;
  final Function function;
  final bool originalIcon;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return GestureDetector(
      onTap: () {
        function();
      },
      child: Container(
        constraints: const BoxConstraints(minHeight: 91),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.cardDark : Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color:
                      isDarkMode ? AppColors.backgroundDark : AppColors.neutros,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    primerIcon,
                    height: 30,
                    width: 30,
                    colorFilter: originalIcon
                        ? null
                        : ColorFilter.mode(
                            isDarkMode
                                ? AppColors.secundariosSec08
                                : AppColors.primarioDark,
                            BlendMode.srcIn,
                          ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      titulo,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 21.6 / 18,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  Text(
                    subtitulo,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.grisColor,
                      height: 16.8 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: SvgPicture.asset(
                'assets/icons/perfil/arrow_perfil.svg',
                height: 30,
                width: 30,
                colorFilter: const ColorFilter.mode(
                  AppColors.tabsBolsapp,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
