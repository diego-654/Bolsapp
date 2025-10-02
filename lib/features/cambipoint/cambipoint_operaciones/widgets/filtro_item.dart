import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';

class FiltroEstadoItem extends StatelessWidget {
  final Estado filtro;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDarkMode;
  final Color colorDarkMode;
  final Color colorLightMode;

  const FiltroEstadoItem({
    super.key,
    required this.filtro,
    required this.isSelected,
    required this.onTap,
    required this.isDarkMode,
    required this.colorDarkMode,
    required this.colorLightMode,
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
                    : Colors.white,
              ),
              padding: const EdgeInsets.all(9),
              child: SvgPicture.asset(
                'assets/icons/estado-filtro-${filtro.id}.svg',
                width: 23,
                height: 21,
                colorFilter: ColorFilter.mode(
                  isDarkMode ? colorDarkMode : colorLightMode,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Text(
              filtro.nombre,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isDarkMode ? FontWeight.w400 : FontWeight.w500,
                fontFamily: 'Inter',
                color: isDarkMode ? colorDarkMode : colorLightMode,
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

class FiltroTipoItem extends StatelessWidget {
  final Tipo filtro;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDarkMode;

  const FiltroTipoItem({
    super.key,
    required this.filtro,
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
                'assets/icons/tipo-filtro-${filtro.id}.png',
                width: 23,
                height: 21,
                color: isDarkMode ? AppColors.green14 : AppColors.greenBackground2,
                colorBlendMode: BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              filtro.nombre,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isDarkMode ? FontWeight.w400 : FontWeight.w500,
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
