import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/mis_cuentas/models/mis_cuenta_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardMovimientoWeb extends ConsumerWidget {
  const CardMovimientoWeb({
    super.key,
    required this.movimiento,
  });

  final Movimiento? movimiento;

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
                ? AppColors.primarioLight
                : AppColors.primariosLightPri5,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Center(
              child: Text(
                movimiento?.transaccionDesc ?? '',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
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
                movimiento?.concepto ?? '',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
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
                movimiento?.monto ?? '',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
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
                movimiento?.saldo ?? '',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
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
                movimiento?.fechaMovimiento ?? '',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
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
