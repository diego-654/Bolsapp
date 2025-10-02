import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class TipoCambioCard extends ConsumerWidget {
  const TipoCambioCard({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappInicioState = ref.watch(bolsappInicioProvider);

    return DecoratedSliver(
      decoration: BoxDecoration(
          color: isDarkMode ? AppColors.tipoCambioDark : AppColors.ligthGreen),
      sliver: SliverToBoxAdapter(
        child: Container(
          height: 67,
          width: double.infinity,
          padding: const EdgeInsets.only(
              left: 16, right: 16, top: 12.5, bottom: 12.5),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: isDarkMode
                        ? AppColors.fondoCardDark
                        : AppColors.estadoExito,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/perfil/coins_swap_02.svg',
                      height: 24,
                      width: 24,
                      colorFilter: ColorFilter.mode(
                        isDarkMode ? AppColors.estadoExito03 : Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TIPO DE CAMBIO (BCRP)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 16.8 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Compra: ',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 16.8 / 14,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              TextSpan(
                                text:
                                    double.parse(bolsappInicioState.tipoCambio)
                                        .toString(),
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
                            ],
                          ),
                        ),
                        // const Spacer(),
                        // Padding(
                        //   padding: const EdgeInsets.only(right: 4.5),
                        //   child: SvgPicture.asset('assets/icons/chevron_up.svg',
                        //       width: 12,
                        //       height: 12,
                        //       colorFilter: const ColorFilter.mode(
                        //           AppColors.estadoExito, BlendMode.srcIn)),
                        // ),
                        // Text(
                        //   '0.58%',
                        //   style: TextStyle(
                        //     fontSize: 10,
                        //     fontWeight: FontWeight.w500,
                        //     color: isDarkMode
                        //         ? AppColors.estadoExito03
                        //         : AppColors.estadoExito,
                        //     height: 10 / 10,
                        //     leadingDistribution: TextLeadingDistribution.even,
                        //   ),
                        // ),

                        // const Spacer(),
                        const SizedBox(
                          width: 15,
                        ),
                        Container(
                          height: 16,
                          width: 1,
                          color: isDarkMode
                              ? AppColors.grisesLightgray04
                              : AppColors.grisesLightgray06,
                        ),
                        const SizedBox(
                          width: 15,
                        ),
                        // const Spacer(),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Venta: ',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 16.8 / 14,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              TextSpan(
                                text:
                                    double.parse(bolsappInicioState.tipoCambio)
                                        .toString(),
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
                            ],
                          ),
                        ),
                        // const Spacer(),
                        // Padding(
                        //   padding: const EdgeInsets.only(right: 4.5),
                        //   child: SvgPicture.asset('assets/icons/chevron_up.svg',
                        //       width: 12,
                        //       height: 12,
                        //       colorFilter: const ColorFilter.mode(
                        //           AppColors.estadoExito, BlendMode.srcIn)),
                        // ),
                        // Text(
                        //   '0.58%',
                        //   style: TextStyle(
                        //     fontSize: 10,
                        //     fontWeight: FontWeight.w500,
                        //     color: isDarkMode
                        //         ? AppColors.estadoExito03
                        //         : AppColors.estadoExito,
                        //     height: 10 / 10,
                        //     leadingDistribution: TextLeadingDistribution.even,
                        //   ),
                        // ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
