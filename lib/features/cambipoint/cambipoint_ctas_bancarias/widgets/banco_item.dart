import 'package:flutter/material.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/providers/cambipoint_ctas_bancarias_provider.dart';

class BancoItem extends StatelessWidget {
  final Banco banco ;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDarkMode;

  const BancoItem({
    super.key,
    required this.banco,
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
            Image.asset(
              banco.icono,
              width: 32,
              height: 32,
            ),
            const SizedBox(width: 16),
            Text(
              banco.nombre,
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
