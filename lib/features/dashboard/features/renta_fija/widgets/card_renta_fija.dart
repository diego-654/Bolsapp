import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/models/renta_fija_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardRentaFija extends ConsumerWidget {
  const CardRentaFija({
    super.key,
    required this.location,
    required this.cuenta,
  });

  final Function location;
  final Cuenta? cuenta;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(
        left: 12,
        right: 12,
        top: 19,
        bottom: 19,
      ),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        onTap: () {
          location();
        },
        minVerticalPadding: 0,
        contentPadding: EdgeInsetsDirectional.zero,
        title: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    cuenta?.tipoDocumento ?? '',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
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
                      cuenta?.aceptante ?? '',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 18 / 15,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              width: 8,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Valor futuro: ${cuenta?.valorFuturo}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 14.4 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(
                  height: 6,
                ),
                Text(
                  cuenta?.valorActual ?? '',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 21.6 / 18,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ],
            ),
            const SizedBox(
              width: 8,
            ),
            SvgPicture.asset(
              'assets/icons/chevron_right_icon.svg',
              height: 24,
              width: 24,
              colorFilter: const ColorFilter.mode(
                AppColors.ctaC300,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
