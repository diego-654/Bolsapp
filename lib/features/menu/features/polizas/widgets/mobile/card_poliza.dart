import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/models/poliza_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardPolizamobile extends ConsumerWidget {
  const CardPolizamobile({
    super.key,
    required this.onPress,
    required this.poliza,
  });

  final Function onPress;
  final Poliza poliza;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Container(
      constraints: const BoxConstraints(minHeight: 68),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextButton(
        onPressed: () {
          onPress();
        },
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.only(
            left: 17,
            right: 8,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(
                  right: 8,
                  top: 15,
                  bottom: 15,
                ),
                decoration: const BoxDecoration(
                  border: Border(
                    right: BorderSide(
                      color: AppColors.primarioLight,
                      width: 1,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            poliza.fechaRegistro,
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
                            poliza.tipoOperacion,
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
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Valor: ${poliza.valor}',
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
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Operación: ',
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
                                TextSpan(
                                  text: poliza.operacion,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: poliza.operacion == 'Compra'
                                        ? AppColors.estadoExito
                                        : AppColors.secundariosSec201,
                                    height: 14.4 / 12,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.only(left: 14),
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
                    'assets/icons/arrow_right.svg',
                    height: 24,
                    width: 24,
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
