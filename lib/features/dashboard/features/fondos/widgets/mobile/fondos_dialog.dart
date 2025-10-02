import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/models/fondos_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/dialog_item.dart';

class FondoDialog extends ConsumerWidget {
  const FondoDialog({super.key, required this.fondo});

  final Fondo fondo;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return AlertDialog(
      contentPadding: const EdgeInsets.only(
        top: 14,
        left: 23,
        right: 9,
      ),
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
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
                    isDarkMode ? Colors.white : AppColors.primario300,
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
                      fondo.nombreFondo,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 16.8 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    DialogItem(
                      item: 'Código del fondo',
                      value: fondo.codFondo,
                    ),
                    DialogItem(
                      item: 'Código de partícipe',
                      value: fondo.codParticipe,
                    ),
                    DialogItem(
                      item: 'Valor cuota',
                      value: fondo.valorCuota,
                    ),
                    DialogItem(
                      item: 'Saldo de cuotas',
                      value: fondo.saldoCuotas,
                    ),
                    DialogItem(
                      item: 'Valor actual',
                      value: fondo.valorActual,
                    ),
                    const SizedBox(
                      height: 32,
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
