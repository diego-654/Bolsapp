import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/models/renta_fija_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardRentaFijaWeb extends ConsumerWidget {
  const CardRentaFijaWeb({
    super.key,
    required this.onPress,
    required this.cuenta,
  });

  final Function onPress;
  final Cuenta? cuenta;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    return Container(
      height: 65,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.appBarDark : Colors.transparent,
        border: Border(
          bottom: BorderSide(
            color: isDarkMode
                ? AppColors.primariosLightPri5
                : AppColors.primariosLightPri5,
          ),
        ),
      ),
      child: TextButton(
        onPressed: () {
          onPress();
        },
        style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0),
        )),
        child: Row(
          children: [
            Expanded(
              flex: 100,
              child: Center(
                child: Text(
                  cuenta?.tipoDocumento ?? '',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 100,
              child: Center(
                child: Text(
                  cuenta?.emisor ?? '',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 100,
              child: Center(
                child: Text(
                  cuenta?.valorInvertido ?? '',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 100,
              child: Center(
                child: Text(
                  cuenta?.rendimientoAnual ?? '',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 100,
              child: Center(
                child: Text(
                  cuenta?.fechaCompra ?? '',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 100,
              child: Center(
                child: Text(
                  cuenta?.fechaVencimiento ?? '',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 150,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Text(
                      'Más información',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: isDarkMode
                            ? AppColors.secundariosSec03
                            : AppColors.ctaC300,
                        height: 16.8 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  SvgPicture.asset(
                    'assets/icons/portafolio_card_mobile_arrow.svg',
                    height: 24,
                    width: 24,
                    colorFilter: ColorFilter.mode(
                      isDarkMode
                          ? AppColors.ctaC300
                          : AppColors.secundariosSec03,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
