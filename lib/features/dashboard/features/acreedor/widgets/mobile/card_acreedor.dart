import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/models/acreedor_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardAcreedor extends ConsumerWidget {
  const CardAcreedor({
    super.key,
    required this.onPress,
    required this.acreedor,
  });

  final Function onPress;
  final Acreedor acreedor;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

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
                  right: 16,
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Vencimiento ${acreedor.fechaVencimiento}',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 1,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 11,
                        ),
                        Text(
                          acreedor.nemonico,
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
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Valor de vcto:',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 10 / 10,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Text(
                          acreedor.valorVencimiento,
                          style: TextStyle(
                            fontSize: 14,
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
