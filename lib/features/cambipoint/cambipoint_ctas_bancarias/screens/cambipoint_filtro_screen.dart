import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointFiltroScreen extends ConsumerStatefulWidget {
  const CambipointFiltroScreen({super.key});

  @override
  CambipointFiltroScreenState createState() => CambipointFiltroScreenState();
}

class CambipointFiltroScreenState
    extends ConsumerState<CambipointFiltroScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    return Scaffold(
      appBar: CustomCambipointAppBar(
        onBack: () {
          context.go('/cambipoint-ctas-bancarias');
        },
        text: 'Filtrar por',
      ),
      body: Container(
        color: isDarkMode ? AppColors.greenBackground : Colors.white,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(top: 24, left: 24, right: 24),
              sliver: SliverToBoxAdapter(
                child: GestureDetector(
                  onTap: () {
                    routerMobile
                        .push('/cambipoint-ctas-bancarias-filtro-banco');
                  },
                  child: Container(
                    width: 366,
                    height: 58,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 11),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color:
                            isDarkMode ? AppColors.green5 : AppColors.green29,
                      ),
                      color:
                          isDarkMode ? AppColors.greenBackground : Colors.white,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: isDarkMode
                                ? AppColors.greenBackgroundPopup
                                : AppColors.green15,
                          ),
                          padding: const EdgeInsets.all(9),
                          child: SvgPicture.asset(
                            'assets/icons/banco-filter.svg',
                            width: 21,
                            height: 21,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.green14
                                  : AppColors.green18,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        const SizedBox(width: 18),
                        Text(
                          'Bancos',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.greenBackground2,
                            height: 18 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: 28,
                          height: 28,
                          child: SvgPicture.asset(
                            'assets/icons/arrow_right.svg',
                            width: 7,
                            height: 14,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.green5
                                  : AppColors.greenBackground2,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 24, left: 24, right: 24),
              sliver: SliverToBoxAdapter(
                child: GestureDetector(
                  onTap: () {
                    routerMobile.push('/cambipoint-ctas-bancarias-filtro-tipo');
                  },
                  child: Container(
                    width: 366,
                    height: 58,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 11),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color:
                            isDarkMode ? AppColors.green5 : AppColors.green29,
                      ),
                      color:
                          isDarkMode ? AppColors.greenBackground : Colors.white,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: isDarkMode
                                ? AppColors.greenBackgroundPopup
                                : AppColors.green15,
                          ),
                          padding: const EdgeInsets.all(9),
                          child: SvgPicture.asset(
                            'assets/icons/moneda-filter.svg',
                            width: 21,
                            height: 21,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.green14
                                  : AppColors.green18,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        const SizedBox(width: 18),
                        Text(
                          'Tipo de moneda',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.greenBackground2,
                            height: 18 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: 28,
                          height: 28,
                          child: SvgPicture.asset(
                            'assets/icons/arrow_right.svg',
                            width: 7,
                            height: 14,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.green5
                                  : AppColors.greenBackground2,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 24, left: 24, right: 24),
              sliver: SliverToBoxAdapter(
                child: GestureDetector(
                  onTap: () {
                    routerMobile
                        .push('/cambipoint-ctas-bancarias-filtro-estado');
                  },
                  child: Container(
                    width: 366,
                    height: 58,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 11),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color:
                            isDarkMode ? AppColors.green5 : AppColors.green29,
                      ),
                      color:
                          isDarkMode ? AppColors.greenBackground : Colors.white,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: isDarkMode
                                ? AppColors.greenBackgroundPopup
                                : AppColors.green15,
                          ),
                          padding: const EdgeInsets.all(9),
                          child: SvgPicture.asset(
                            'assets/icons/estado-filter.svg',
                            width: 21,
                            height: 21,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.green14
                                  : AppColors.green18,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        const SizedBox(width: 18),
                        Text(
                          'Estado de validacion',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.greenBackground2,
                            height: 18 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: 28,
                          height: 28,
                          child: SvgPicture.asset(
                            'assets/icons/arrow_right.svg',
                            width: 7,
                            height: 14,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.green5
                                  : AppColors.greenBackground2,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
