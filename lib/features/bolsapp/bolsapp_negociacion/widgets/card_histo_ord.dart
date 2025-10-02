import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/ordenes_historicas_response.dart';

class CardHistOrdn extends ConsumerWidget {
  const CardHistOrdn(
      {super.key, required this.function, required this.ordenHistorica});

  final Function function;
  final OrdenHistorica ordenHistorica;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return GestureDetector(
      onTap: () {
        function();
      },
      child: Container(
        height: 128,
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.cardDark : Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: TextSpan(
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                        children: [
                          const TextSpan(
                            text: 'Cantidad: ',
                          ),
                          TextSpan(
                              text: NumberFormatter.formatString(
                                  ordenHistorica.ctit11),
                              style: const TextStyle(
                                  height: 1, fontWeight: FontWeight.w500)),
                        ]),
                  ),
                  RichText(
                    text: TextSpan(
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                        children: [
                          const TextSpan(
                            text: 'Valor: ',
                          ),
                          TextSpan(
                              text: ordenHistorica.nemonico,
                              style: const TextStyle(
                                  height: 1, fontWeight: FontWeight.w500)),
                        ]),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 14.4 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                      children: [
                        const TextSpan(
                          text: 'Precio: ',
                        ),
                        TextSpan(
                            text: NumberFormatter.formatString(
                                ordenHistorica.vmax11),
                            style: const TextStyle(
                                height: 1, fontWeight: FontWeight.w500)),
                      ]),
                ),
                RichText(
                  text: TextSpan(
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 14.4 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                      children: [
                        const TextSpan(
                          text: 'Operación: ',
                        ),
                        TextSpan(
                            text: ordenHistorica.cv == 'C' ? 'Compra' : 'Venta',
                            style: TextStyle(
                                height: 1,
                                fontWeight: FontWeight.w500,
                                color: ordenHistorica.cv == 'C'
                                    ? AppColors.estadoExito
                                    : AppColors.secundariosSec201)),
                      ]),
                ),
              ],
            ),
            const SizedBox(
              height: 8,
            ),
            RichText(
              text: TextSpan(
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color:
                        isDarkMode ? Colors.white : AppColors.primario300,
                    height: 14.4 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                  children: [
                    const TextSpan(
                      text: 'Estado: ',
                    ),
                    TextSpan(
                        text: ordenHistorica.cres11,
                        style: const TextStyle(
                            height: 1, fontWeight: FontWeight.w500)),
                  ]),
            ),
            const Spacer(),
            Container(
              width: double.infinity,
              height: 1,
              color: AppColors.plomo9,
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Text(
                    'Más información',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode
                          ? AppColors.secundariosLight02
                          : AppColors.masInfoColor,
                      height: 12 / 12,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ),
                SvgPicture.asset(
                  'assets/icons/portafolio_card_mobile_arrow.svg',
                  height: 20,
                  width: 20,
                  colorFilter: ColorFilter.mode(
                    isDarkMode
                        ? AppColors.secundariosLight02
                        : AppColors.ctaC300,
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
