import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ConfirmacionActualizarTiempoDialog extends ConsumerWidget {
  final bool estaModificando;
  const ConfirmacionActualizarTiempoDialog({
    super.key,
    this.estaModificando = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return AlertDialog(
      contentPadding:
          const EdgeInsets.only(top: 44, bottom: 32, left: 24, right: 24),
      backgroundColor:
          isDarkMode ? AppColors.greenBackgroundPopup : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: 350,
        height: 454,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 96,
              height: 96,
              child: SvgPicture.asset(
                'assets/icons/dollar-euro-exchange.svg',
                width: 64,
                height: 80,
              ),
            ),
            const SizedBox(
              height: 32,
            ),
            Text(
              'El tipo de cambio se\nha actualizado',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
                color: isDarkMode ? Colors.white : AppColors.greenBackground2,
                height: 22 / 20,
                leadingDistribution: TextLeadingDistribution.even,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 32,
            ),
            RichText(
              text: TextSpan(
                text: 'Por favor haz click en ',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Inter',
                  color: isDarkMode ? Colors.white : AppColors.greenBackground2,
                  height: 19.2 / 16,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
                children: [
                  TextSpan(
                    text: 'Actualizar',
                    style: TextStyle(
                      color: isDarkMode ? AppColors.green14 : AppColors.green10,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Inter',
                    ),
                  ),
                  TextSpan(
                    text:
                        ' para continuar la operación con el nuevo cambio, si no deseas continuar, clic en ',
                    style: TextStyle(
                      color: isDarkMode
                          ? Colors.white
                          : AppColors.greenBackground2,
                      fontFamily: 'Inter',
                    ),
                  ),
                  TextSpan(
                    text: 'salir de la operación.',
                    style: TextStyle(
                      color: isDarkMode ? AppColors.green14 : AppColors.green10,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ),
              maxLines: 10,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 30),
            CustomButton(
              text: 'Actualizar',
              onTap: () async {
                if (!estaModificando) {
                  await ref
                      .read(cambipointCambiarProvider.notifier)
                      .updateCambioUtilizado();
                } else {
                  await ref
                      .read(cambipointOperacionesProvider.notifier)
                      .updateCambioUtilizado();
                }
                ref.read(cambipointCambiarProvider.notifier).startTimer();
                context.pop();
              },
              radius: 8,
              height: 58,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 24),
            Center(
              child: GestureDetector(
                onTap: () {
                  context.pop();
                  estaModificando
                      ? context.go('/cambipoint-operaciones')
                      : context.go('/cambipoint-cambiar');
                },
                child: Text(
                  'Salir de operación',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color: isDarkMode
                        ? AppColors.green8
                        : AppColors.greenBackground2,
                    height: 18 / 16,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
