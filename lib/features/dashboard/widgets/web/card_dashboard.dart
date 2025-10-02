import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardDashboardWeb extends ConsumerWidget {
  const CardDashboardWeb({
    super.key,
    required this.title,
    required this.valor,
    required this.porcentaje,
    required this.location,
    required this.icon,
  });

  final String title;
  final String valor;
  final String porcentaje;
  final String location;
  final String icon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    double porcentajeValor = 0;

    if (double.tryParse(porcentaje.replaceAll("%", "")) != null) {
      //se agrega esta validacion por que a veces el servicio devuelve "NaN%"
      if (double.tryParse(porcentaje.replaceAll("%", ""))!.isFinite) {
        porcentajeValor = double.tryParse(porcentaje.replaceAll("%", ""))!;
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: isDarkMode
            ? null
            : [
                BoxShadow(
                  color: const Color(0xFFB6B6D2).withOpacity(0.6),
                  blurRadius: 14,
                  spreadRadius: 0,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: TextButton(
        onPressed: () {
          context.go(location);
        },
        style: TextButton.styleFrom(
          padding: const EdgeInsets.only(
            top: 24,
            left: 16,
            right: 24,
            bottom: 34,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: isDarkMode
                        ? AppColors.backgroundDark
                        : AppColors.casiBlanco2,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      icon,
                      height: 24,
                      width: 24,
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
                  width: 14,
                ),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 19.2 / 16,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                )
              ],
            ),
            const Spacer(),
            const SizedBox(
              height: 12,
            ),
            Text(
              valor,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isDarkMode ? Colors.white : AppColors.primario300,
                height: 19.2 / 16,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
            const SizedBox(
              height: 9.5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  '$porcentajeValor%',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 14.4 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 3.5,
            ),
            SizedBox(
              height: 5,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: LinearProgressIndicator(
                  value: porcentajeValor / 100,
                  backgroundColor: AppColors.plomo8,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(AppColors.ctaC300),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
