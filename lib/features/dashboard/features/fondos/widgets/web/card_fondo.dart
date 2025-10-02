import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/models/fondos_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardFondoWeb extends ConsumerWidget {
  const CardFondoWeb({
    super.key,
    required this.fondo,
  });

  final Fondo fondo;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    return Container(
      height: 65,
      padding: const EdgeInsets.symmetric(horizontal: 36),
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
      child: Row(
        children: [
          Expanded(
            child: Center(
              child: Text(
                fondo.nombreFondo,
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
            child: Center(
              child: Text(
                fondo.codFondo,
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
            child: Center(
              child: Text(
                fondo.codParticipe,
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
            child: Center(
              child: Text(
                fondo.valorActual,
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
            child: Center(
              child: Text(
                fondo.valorCuota,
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
            child: Center(
              child: Text(
                fondo.valorActual,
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
        ],
      ),
    );
  }
}
