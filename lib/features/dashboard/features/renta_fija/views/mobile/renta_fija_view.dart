import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/providers/renta_fija_provider.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/widgets/card_renta_fija.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/widgets/renta_fija_dialog.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_moneda.dart';

class RentaFijaMobileView extends ConsumerWidget {
  const RentaFijaMobileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rentaFijaState = ref.watch(rentaFijaProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Scaffold(
      appBar: CustomMenuBar(
        onBack: () {
          AppRouter.pop('/dashboard');
        },
        text: 'Mi Renta fija',
      ),
      body: Container(
        color: isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
        child: CustomScrollView(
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
                      height: 136,
                      width: double.infinity,
                      padding: const EdgeInsets.only(
                        left: 16,
                        right: 16,
                        top: 15,
                        bottom: 15,
                      ),
                      decoration: BoxDecoration(
                        color: isDarkMode ? AppColors.cardDark : Colors.white,
                        border: Border.all(
                          color: isDarkMode
                              ? AppColors.primariosLightPri5
                              : AppColors.primarioLight,
                          width: isDarkMode ? 1 : 0.5,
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
                                    'assets/icons/coins_hand_acciones.svg',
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
                                'Mi renta fija total',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 21.6 / 18,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              const Spacer(),
                              SwitchMoneda(
                                onChange: () {
                                  ref
                                      .read(rentaFijaProvider.notifier)
                                      .initData();
                                  ref
                                      .read(rentaFijaProvider.notifier)
                                      .getRentaFija();
                                },
                              ),
                            ],
                          ),
                          const Spacer(),
                          Container(
                            height: 1,
                            width: 331,
                            color: AppColors.primarioLight,
                          ),
                          const Spacer(),
                          Text(
                            rentaFijaState.rentaFijaData?.total ?? '',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 38.4 / 32,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 25,
                vertical: 20,
              ),
              sliver: SliverList.separated(
                itemBuilder: (context, index) {
                  return Center(
                    child: CardRentaFija(
                      cuenta: rentaFijaState.rentaFijaData?.cuentas[index],
                      location: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return RentaFijaDialog(
                                cuenta: rentaFijaState
                                    .rentaFijaData?.cuentas[index]);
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
                itemCount: rentaFijaState.rentaFijaData?.cuentas.length ?? 0,
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: 30),
            )
          ],
        ),
      ),
    );
  }
}
