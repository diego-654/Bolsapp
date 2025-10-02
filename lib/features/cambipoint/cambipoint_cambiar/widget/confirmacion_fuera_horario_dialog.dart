import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ConfirmacionFueraHorarioDialog extends ConsumerWidget {
  const ConfirmacionFueraHorarioDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return AlertDialog(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      backgroundColor:
          isDarkMode ? AppColors.greenBackgroundPopup : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: 350,
        height: 404,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 96,
              height: 96,
              child: SvgPicture.asset(
                'assets/icons/time_icon.svg',
                width: 64,
                height: 80,
              ),
            ),
            const SizedBox(
              height: 32,
            ),
            Text(
              '¡Volveremos pronto!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
                color: isDarkMode ? Colors.white : AppColors.greenBackground2,
                height: 22 / 20,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
            const SizedBox(
              height: 32,
            ),
            Text(
              'Te encuentras fuera del horario para realizar nuevas operaciones, mientras tanto, puedes consultar tu historial de operaciones.',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                fontFamily: 'Inter',
                color: isDarkMode ? Colors.white : AppColors.greenBackground2,
                height: 19.2 / 16,
                leadingDistribution: TextLeadingDistribution.even,
              ),
              maxLines: 10,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(
              height: 42,
            ),
            CustomButton(
              text: 'ENTIENDO Y DESEO CONTINUAR',
              width: 302,
              height: 58,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              onTap: () {
                context.pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
