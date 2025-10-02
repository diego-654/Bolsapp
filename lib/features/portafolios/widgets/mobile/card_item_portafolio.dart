import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_check_select.dart';

class CardItemPortafolio extends ConsumerWidget {
  const CardItemPortafolio({
    super.key,
    required this.portafolio,
    required this.onPress,
    required this.icon,
    this.selectorActivo,
  });

  final Portafolio portafolio;
  final Function onPress;
  final String icon;
  final bool? selectorActivo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      constraints: const BoxConstraints(
        minHeight: 80,
      ),
      child: TextButton(
        onPressed: () {
          onPress();
        },
        style: TextButton.styleFrom(
          padding: EdgeInsets.only(
            left: 12,
            right: selectorActivo != null ? 26 : 8,
            top: 16,
            bottom: 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? AppColors.backgroundDark
                          : AppColors.casiBlanco2,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        icon,
                        height: 28,
                        width: 28,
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
                    width: 15,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          portafolio.nombreCuenta,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? AppColors.white
                                : AppColors.primario300,
                            height: 21.6 / 18,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 6,
                        ),
                        //cambio codCliente por CodSab
                        Text(
                          '${portafolio.portafolio} - Cod: ${portafolio.codigoSab}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? AppColors.white
                                : AppColors.primario300,
                            height: 1,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            selectorActivo != null
                ? CustomCheckSelect(isSelected: selectorActivo!)
                : SvgPicture.asset(
                    'assets/icons/arrow_right.svg',
                    height: 32,
                    width: 32,
                    colorFilter: const ColorFilter.mode(
                      AppColors.ctaC300,
                      BlendMode.srcIn,
                    ),
                  )
          ],
        ),
      ),
    );
  }
}
