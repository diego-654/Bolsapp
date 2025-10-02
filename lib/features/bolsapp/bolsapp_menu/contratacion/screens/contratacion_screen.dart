import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_menu/provider/bolsapp_menu_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class ContratacionScreen extends ConsumerStatefulWidget {
  const ContratacionScreen({super.key});

  @override
  ContratacionScreenState createState() => ContratacionScreenState();
}

class ContratacionScreenState extends ConsumerState<ContratacionScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(bolsappMenuProvider.notifier).getComisionesBVL();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final bolsappMenuState = ref.watch(bolsappMenuProvider);

    return Scaffold(
      appBar: CustomMenuBar(
        onBack: () {
          context.pop();
        },
        text: 'Contratación',
      ),
      body: Container(
        color: isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.only(
                    left: 25, right: 25, top: 25, bottom: 25),
                child: Column(
                  children: [
                    Container(
                      height: 743,
                      padding:
                          const EdgeInsets.only(right: 20, left: 20, top: 30),
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: isDarkMode ? AppColors.cardDark : Colors.white,
                          borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Text(
                              'Contratación',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color: isDarkMode
                                    ? Colors.white
                                    : AppColors.primario300,
                                height: 24 / 20,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Text(
                            'Mercado Local',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: isDarkMode
                                  ? AppColors.secundariosLight02
                                  : AppColors.ctaC300,
                              height: 18 / 15,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            'Comisión Mínima',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: isDarkMode
                                  ? AppColors.secundariosLight02
                                  : AppColors.ctaC300,
                              height: 18 / 15,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Container(
                            width: double.infinity,
                            height: 1,
                            color: AppColors.primarioLight,
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            'Comisión Lab',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 18 / 15,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            bolsappMenuState.comisionLab?.description ?? '',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 18 / 15,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Container(
                            width: double.infinity,
                            height: 1,
                            color: AppColors.primarioLight,
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            'Otras Comisiones',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 18 / 15,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            bolsappMenuState.otraComision?.description ?? '',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 18 / 15,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Container(
                            height: 78,
                            padding: const EdgeInsets.only(
                              left: 20,
                              right: 10,
                            ),
                            decoration: BoxDecoration(
                                color: isDarkMode
                                    ? AppColors.appBarDark
                                    : AppColors.casiBlanco2,
                                borderRadius: BorderRadius.circular(8)),
                            child: Center(
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    const TextSpan(
                                      text: 'NOTA: ',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.secundariosLight02,
                                        height: 18 / 15,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          'El cobro de comisiones es por cada valor operado.',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                        color: isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                        height: 18 / 15,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 25,
                          ),
                          Center(
                            child: Text(
                              'TARIFARIO DE SERVICIOS\nRELACIONADOS A ACTIVIDADES\nDE INTERMEDIACIÓN',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: isDarkMode
                                    ? Colors.white
                                    : AppColors.primario300,
                                height: 19.2 / 16,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 25,
                          ),
                          GestureDetector(
                            onTap: () {
                              ref
                                  .read(bolsappMenuProvider.notifier)
                                  .descargarTarifario();
                            },
                            child: Container(
                              height: 57,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: isDarkMode
                                      ? AppColors.backgroundDark
                                      : AppColors.grisesLightgray07),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Tarifario de servicios',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: isDarkMode
                                          ? Colors.white
                                          : AppColors.primario300,
                                      height: 18 / 15,
                                      leadingDistribution:
                                          TextLeadingDistribution.even,
                                    ),
                                  ),
                                  Container(
                                    width: 42,
                                    height: 42,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: isDarkMode
                                          ? AppColors.cardDark
                                          : AppColors.casiBlanco2,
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
                            ),
                          )
                        ],
                      ),
                    )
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
