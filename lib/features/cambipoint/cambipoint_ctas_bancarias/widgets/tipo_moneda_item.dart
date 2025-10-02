import 'package:flutter/material.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/providers/cambipoint_ctas_bancarias_provider.dart';

class TipoMonedaItem extends StatelessWidget {
  final TipoMoneda tipoMoneda;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDarkMode;

  const TipoMonedaItem({
    super.key,
    required this.tipoMoneda,
    required this.isSelected,
    required this.onTap,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: isDarkMode ? AppColors.greenBackground : Colors.white,
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: isDarkMode
                    ? AppColors.greenBackgroundPopup
                    : AppColors.green15,
              ),
              padding: const EdgeInsets.all(9),
              child: Image.asset(
                'assets/icons/tipo-moneda-${tipoMoneda.id}.png',
                width: 32,
                height: 32,
                color:
                    isDarkMode ? AppColors.green14 : AppColors.greenBackground2,
                colorBlendMode: BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              tipoMoneda.nombre,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                fontFamily: 'Inter',
                color: isDarkMode ? Colors.white : AppColors.greenBackground2,
                height: 18 / 16,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
            const Spacer(),
            Container(
              width: 24,
              height: 24,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13),
                border: Border.all(
                  color: isDarkMode
                      ? isSelected
                          ? AppColors.green1
                          : AppColors.green5
                      : isSelected
                          ? AppColors.green1
                          : AppColors.green23,
                ),
                color: isDarkMode ? AppColors.greenBackground : Colors.white,
              ),
              child: isSelected
                  ? Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        color: AppColors.green1,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
