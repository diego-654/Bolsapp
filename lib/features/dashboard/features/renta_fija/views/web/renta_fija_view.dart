import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/providers/renta_fija_provider.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/widgets/renta_fija_dialog.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/widgets/web/card_renta_fija.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_moneda.dart';

class RentaFijaWebView extends ConsumerWidget {
  const RentaFijaWebView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rentaFijaState = ref.watch(rentaFijaProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    ref.listen(monedaProvider, (oldState, newState) {
      ref.read(rentaFijaProvider.notifier).initData();
      ref.read(rentaFijaProvider.notifier).getRentaFija();
    });

    return Scaffold(
      body: Column(
        children: [
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {
                context.go('/dashboard');
              },
              child: Container(
                padding: const EdgeInsets.only(
                  top: 24,
                  bottom: 12,
                ),
                margin: const EdgeInsets.only(
                  left: 32,
                  right: 32,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isDarkMode
                          ? AppColors.primarioLight
                          : AppColors.azul4,
                      width: 0.5,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/chevron-right.svg',
                      height: 28,
                      width: 28,
                      colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.secundariosSec03
                            : AppColors.secundariosSec03,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(
                      width: 16,
                    ),
                    Text(
                      'Rentas fijas',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 18 / 15,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.only(
                      top: 32,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: Container(
                            height: 147,
                            width: double.infinity,
                            constraints: const BoxConstraints(
                              maxWidth: 520,
                            ),
                            padding: const EdgeInsets.only(
                              left: 16,
                              right: 16,
                              top: 15,
                              bottom: 15,
                            ),
                            decoration: BoxDecoration(
                              color: isDarkMode
                                  ? AppColors.cardDark
                                  : Colors.white,
                              border: Border.all(
                                color: isDarkMode
                                    ? AppColors.primariosLightPri5
                                    : AppColors.primarioLight,
                                width: 1,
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
                                    const SwitchMoneda(),
                                  ],
                                ),
                                const Spacer(),
                                Container(
                                  height: 1,
                                  width: double.infinity,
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
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 24,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: isDarkMode
                                ? AppColors.appBarDark
                                : AppColors.white,
                            border: Border(
                              bottom: BorderSide(
                                color: isDarkMode
                                    ? AppColors.primariosLightPri5
                                    : AppColors.primariosLightPri5,
                              ),
                            ),
                          ),
                          height: 59,
                          child: Row(
                            children: encabezados.map((e) {
                              return Expanded(
                                flex: e.flex,
                                child: Center(
                                  child: Text(
                                    e.label,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: isDarkMode
                                          ? AppColors.bodyB2B2Book
                                          : AppColors.secundariosSec09,
                                      height: 16.8 / 14,
                                      leadingDistribution:
                                          TextLeadingDistribution.even,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverList.builder(
                  itemBuilder: (context, index) {
                    return Center(
                      child: CardRentaFijaWeb(
                        cuenta: rentaFijaState.rentaFijaData?.cuentas[index],
                        onPress: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return RentaFijaDialog(
                                cuenta: rentaFijaState
                                    .rentaFijaData?.cuentas[index],
                              );
                            },
                          );
                        },
                      ),
                    );
                  },
                  itemCount: rentaFijaState.rentaFijaData?.cuentas.length ?? 0,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

List<Encabezado> encabezados = [
  Encabezado(label: 'Tipo', flex: 100),
  Encabezado(label: 'Emisor', flex: 100),
  Encabezado(label: 'Valor  invertido', flex: 100),
  Encabezado(label: 'Rendimiento', flex: 100),
  Encabezado(label: 'Fecha de compra', flex: 100),
  Encabezado(label: 'Vencimiento', flex: 100),
  Encabezado(label: '', flex: 150),
];

class Encabezado {
  String label;
  int flex;
  Encabezado({
    required this.label,
    required this.flex,
  });
}
