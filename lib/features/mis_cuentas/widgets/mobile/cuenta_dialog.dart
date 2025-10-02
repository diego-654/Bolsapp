import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/mis_cuentas/models/mis_cuenta_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/dialog_item.dart';

class CuentaDialog extends ConsumerWidget {
  const CuentaDialog({super.key, required this.movimiento});

  final Movimiento? movimiento;

  @override
  Widget build(BuildContext context, ref) {
    final swichState = ref.watch(switchProvider);

    return AlertDialog(
      contentPadding: const EdgeInsets.only(top: 14, left: 23, right: 9),
      backgroundColor:
          swichState.isDarkMode ? AppColors.cardDark : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: Container(
        width: 350,
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: SvgPicture.asset(
                  'assets/icons/x_circle_fondos.svg',
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    swichState.isDarkMode
                        ? Colors.white
                        : AppColors.primario300,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: Column(
                  children: [
                    Text(
                      movimiento?.transaccionDesc ?? '',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: swichState.isDarkMode
                            ? Colors.white
                            : AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(
                      height: 18,
                    ),
                    DialogItem(
                      item: 'Referencia',
                      value: movimiento?.referencia ?? '',
                    ),
                    DialogItem(
                      item: 'Concepto',
                      value: movimiento?.concepto ?? '',
                    ),
                    DialogItem(
                      item: 'Monto',
                      value: movimiento?.monto ?? '',
                    ),
                    DialogItem(
                      item: 'Saldo',
                      value: movimiento?.saldo ?? '',
                    ),
                    DialogItem(
                      item: 'Fecha de movimiento',
                      value: movimiento?.fechaMovimiento ?? '',
                      divisor: false,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
