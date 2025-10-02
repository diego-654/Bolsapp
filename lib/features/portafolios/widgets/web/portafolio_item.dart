import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class PortafolioItemWeb extends ConsumerWidget {
  const PortafolioItemWeb({
    super.key,
    required this.portafolio,
    required this.onPressed,
  });

  final Portafolio portafolio;
  final Function onPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    String locationIcon;

    if (portafolio.portafolio.trim() == "Portafolio Individual") {
      locationIcon = 'assets/icons/user_03.svg';
    } else if (portafolio.portafolio.trim() == "Portafolio Empresa") {
      locationIcon = 'assets/icons/building-06.svg';
    } else {
      locationIcon = 'assets/icons/users-01.svg';
    }

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      constraints: const BoxConstraints(
        maxWidth: 504,
        minHeight: 84,
      ),
      child: TextButton(
        onPressed: () {
          onPressed();
        },
        style: TextButton.styleFrom(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? AppColors.backgroundDark
                          : AppColors.casiBlanco2,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        locationIcon,
                        height: 30,
                        width: 30,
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
                        Text(
                          '${portafolio.portafolio} - Cod: ${portafolio.codigoSab}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? AppColors.grisesLightgray05
                                : AppColors.grisColor,
                            height: 16.8 / 14,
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
              width: 15,
            ),
            SvgPicture.asset(
              'assets/icons/arrow_right.svg',
              height: 34,
              width: 34,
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
