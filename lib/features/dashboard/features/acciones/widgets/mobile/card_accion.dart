import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/models/acciones_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardAccion extends ConsumerWidget {
  const CardAccion({super.key, required this.location, required this.accion});

  final Function location;
  final Accion? accion;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      height: 68,
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 364),
      padding: const EdgeInsets.only(left: 12, right: 6),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: () {
          location();
        },
        minVerticalPadding: 0,
        contentPadding: EdgeInsetsDirectional.zero,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        accion?.titulo ?? '',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(
                        height: 11,
                      ),
                      SizedBox(
                        width: 140,
                        child: Text(
                          accion?.emisor ?? '',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 12 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Stock: ${accion?.cantidadAcciones ?? ''}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 6,
                        ),
                        Text(
                          accion?.ultimaCotizacion.toString() ?? '',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 19.2 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: double.infinity,
              width: 86,
              padding: const EdgeInsets.only(left: 16),
              decoration: const BoxDecoration(
                  border: Border(
                      left: BorderSide(
                          color: AppColors.primarioLight, width: 1))),
              child: Row(
                children: [
                  const Text(
                    'Más info',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColors.masInfoColor,
                      height: 10 / 10,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  SvgPicture.asset(
                    'assets/icons/portafolio_card_mobile_arrow.svg',
                    height: 20,
                    width: 20,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
