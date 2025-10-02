import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/widget/card_bvl.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_menu/provider/bolsapp_menu_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class ReportesScreen extends ConsumerStatefulWidget {
  const ReportesScreen({super.key});

  @override
  ReportesScreenState createState() => ReportesScreenState();
}

class ReportesScreenState extends ConsumerState<ReportesScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final bolsappInicioState = ref.watch(bolsappInicioProvider);

    return Scaffold(
      appBar: CustomMenuBar(
        onBack: () {
          context.pop();
        },
        text: 'Reportes',
      ),
      body: Container(
        color: isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 16, vertical: 16),
              sliver: SliverToBoxAdapter(
                child: SizedBox(
                  height: 95,
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      final valor = bolsappInicioState.valoresCorebit[index];

                      return CardBVL(valorCorebit: valor);
                    },
                    scrollDirection: Axis.horizontal,
                    itemCount: bolsappInicioState.valoresCorebit.length,
                    separatorBuilder: (context, index) {
                      return const SizedBox(
                        width: 8,
                      );
                    },
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.only(
                    left: 16, right: 16, top: 10, bottom: 4),
                child: Column(
                  children: [
                    Text(
                      'Reportes',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 26.4 / 22,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    // Text(
                    //   'Lorem Ipsum is simply dummy text of\nthe printing and typesetting industry.',
                    //   textAlign: TextAlign.center,
                    //   style: TextStyle(
                    //     fontSize: 14,
                    //     fontWeight: FontWeight.w400,
                    //     color:
                    //         isDarkMode ? Colors.white : AppColors.primario300,
                    //     height: 16.8 / 14,
                    //     leadingDistribution: TextLeadingDistribution.even,
                    //   ),
                    // ),
                    const SizedBox(
                      height: 20,
                    ),
                    GestureDetector(
                      onTap: () {
                        ref
                            .read(bolsappMenuProvider.notifier)
                            .descargarReporte(value: 'DIARIO');
                      },
                      child: const CardReporte(
                        nameReporte: 'Reporte Diario',
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    GestureDetector(
                      onTap: () {
                        ref
                            .read(bolsappMenuProvider.notifier)
                            .descargarReporte(value: 'SEMANAL');
                      },
                      child: const CardReporte(
                        nameReporte: 'Reporte Semanal',
                      ),
                    ),
                    // const SizedBox(
                    //   height: 20,
                    // ),
                    // const CardReporte(
                    //   nameReporte: 'Reporte Trimestral',
                    // ),
                    // const SizedBox(
                    //   height: 20,
                    // ),
                    // const CardReporte(
                    //   nameReporte: 'Reporte de estrategia',
                    // ),
                    // const SizedBox(
                    //   height: 20,
                    // ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CardReporte extends ConsumerWidget {
  const CardReporte({super.key, required this.nameReporte});

  final String nameReporte;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Container(
      height: 57,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: isDarkMode ? AppColors.backgroundDark : Colors.white),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            nameReporte,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: isDarkMode ? Colors.white : AppColors.primario300,
              height: 18 / 15,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: isDarkMode ? AppColors.cardDark : AppColors.casiBlanco2,
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/icons/folder-download.svg',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  isDarkMode
                      ? AppColors.coloresBolsapp01
                      : AppColors.primario300,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
