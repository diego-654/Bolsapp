import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/providers/fondos_provider.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/widgets/mobile/card_fondo.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/widgets/mobile/fondos_dialog.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_moneda.dart';

class FondosMobileView extends ConsumerStatefulWidget {
  const FondosMobileView({super.key});

  @override
  FondosMobileViewState createState() => FondosMobileViewState();
}

class FondosMobileViewState extends ConsumerState<FondosMobileView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final fondosState = ref.watch(fondosProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Fondos',
        onBack: () {
          AppRouter.pop('/dashboard');
        },
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                left: 25,
                right: 25,
                top: 28,
                bottom: 4,
              ),
              child: Column(
                children: [
                  Container(
                    height: 73,
                    padding: const EdgeInsets.only(left: 16, right: 16),
                    decoration: BoxDecoration(
                      color: isDarkMode ? AppColors.cardDark : Colors.white,
                      border: Border.all(
                        color: isDarkMode
                            ? AppColors.primariosLightPri5
                            : AppColors.primarioLight,
                        width: 0.5,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: isDarkMode
                                    ? AppColors.backgroundDark
                                    : AppColors.casiBlanco2,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  'assets/icons/safe_fondos_icon.svg',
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
                            Text(
                              'Mis fondos',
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
                            const Spacer(),
                            Column(
                              children: [
                                Text(
                                  'Fondos en:',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.primario300,
                                    height: 14.4 / 12,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                                const SizedBox(
                                  height: 2,
                                ),
                                SwitchMoneda(
                                  onChange: () {
                                    ref
                                        .read(fondosProvider.notifier)
                                        .initData();
                                    ref
                                        .read(fondosProvider.notifier)
                                        .getFondos();
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.only(
              top: 20,
              right: 25,
              left: 25,
              bottom: 40,
            ),
            sliver: SliverList.separated(
              itemBuilder: (context, index) {
                return Center(
                  child: CardFondoMobile(
                    fondo: fondosState.fondos[index],
                    onPress: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return FondoDialog(fondo: fondosState.fondos[index]);
                        },
                      );
                    },
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(
                  height: 16,
                );
              },
              itemCount: fondosState.fondos.length,
            ),
          )
        ],
      ),
    );
  }
}
