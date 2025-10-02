import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/models/orden_renta_fija_response.dart';

class CardOrdenRF extends ConsumerWidget {
  const CardOrdenRF(
      {super.key, required this.location, required this.ordenRentaFija});

  final Function location;
  final OrdenRentaFija ordenRentaFija;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return GestureDetector(
      onTap: () {
        location();
      },
      child: Container(
        height: 68,
        padding: const EdgeInsets.only(
          left: 12,
          right: 12,
          top: 16,
          bottom: 16,
        ),
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.cardDark : Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  ordenRentaFija.tipoInversion,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 12 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                Text(
                  ordenRentaFija.valor,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 12 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: 'Moneda: ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: ordenRentaFija.moneda == 'USD'
                                ? 'Dólares'
                                : 'Soles',
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              height: 12 / 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'Mercado ${ordenRentaFija.tipoMercado}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 14.4 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  width: 20,
                ),
                SvgPicture.asset(
                  'assets/icons/portafolio_card_mobile_arrow.svg',
                  height: 28,
                  width: 28,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
