import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/providers/ordn_inme_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class OrdnInmeIngresoScreen extends ConsumerStatefulWidget {
  const OrdnInmeIngresoScreen({super.key});

  @override
  OrdnInmeIngresoScreenState createState() => OrdnInmeIngresoScreenState();
}

class OrdnInmeIngresoScreenState extends ConsumerState<OrdnInmeIngresoScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Ingreso de ordenes no inmediatas',
        onBack: () {
          AppRouter.pop('/ord-no-inme/term-cond');
        },
      ),
      backgroundColor:
          isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                left: 24,
                right: 24,
                top: 60,
              ),
              child: Column(
                children: [
                  Text(
                    'Información de negociación\nde la acción en tiempo real.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 54,
                  ),
                  ItemIngresoOrdenes(
                    nameConsulta:
                        'Ingreso de Órdenes de Compra de Renta Variable',
                    function: () {
                      ref
                          .read(ordnInmeProvider.notifier)
                          .changeTipoAccion(TipoAccion.comprar);
                      AppRouter.push('/ord-no-inme/buscador');
                    },
                    primerIcon: 'assets/icons/line_chart_up_03.svg',
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  ItemIngresoOrdenes(
                    nameConsulta:
                        'Ingreso de Órdenes de Venta de Renta Variable',
                    function: () {
                      ref
                          .read(ordnInmeProvider.notifier)
                          .changeTipoAccion(TipoAccion.vender);
                      AppRouter.push('/ord-no-inme/buscador');
                    },
                    primerIcon: 'assets/icons/presentation_chart_02.svg',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ItemIngresoOrdenes extends ConsumerWidget {
  const ItemIngresoOrdenes({
    super.key,
    required this.nameConsulta,
    required this.function,
    required this.primerIcon,
  });

  final String nameConsulta;
  final String primerIcon;
  final Function function;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return GestureDetector(
      onTap: () {
        function();
      },
      child: Container(
        height: 78,
        width: double.infinity,
        padding: const EdgeInsets.only(
          left: 16,
          right: 12,
        ),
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
                  borderRadius: BorderRadius.circular(8),
                  color: isDarkMode
                      ? AppColors.backgroundDark
                      : AppColors.casiBlanco2,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    primerIcon,
                    height: 30,
                    width: 30,
                    colorFilter: ColorFilter.mode(
                      isDarkMode
                          ? AppColors.secundariosSec08
                          : AppColors.primario300,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            Flexible(
              child: Text(
                nameConsulta,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 22.4 / 16,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
            SvgPicture.asset(
              'assets/icons/perfil/arrow_perfil.svg',
              height: 30,
              width: 30,
            ),
          ],
        ),
      ),
    );
  }
}
