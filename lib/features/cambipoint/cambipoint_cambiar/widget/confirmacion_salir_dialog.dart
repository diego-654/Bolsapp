import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ConfirmacionSalirDialog extends ConsumerWidget {
  final bool estaModificando;
  final String tapUrl;
  const ConfirmacionSalirDialog({
    super.key,
    this.estaModificando = false,
    this.tapUrl = '',
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return AlertDialog(
      contentPadding:
          const EdgeInsets.only(top: 12, bottom: 52, left: 24, right: 24),
      backgroundColor:
          isDarkMode ? AppColors.greenBackgroundPopup : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: 350,
        height: 400,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () {
                    context.pop();
                  },
                  child: SvgPicture.asset(
                    'assets/icons/close_icon.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      isDarkMode ? Colors.white : AppColors.greenBackground2,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 37),
            SizedBox(
              width: 86,
              height: 86,
              child: SvgPicture.asset(
                'assets/icons/salir_popup.svg',
                width: 70,
                height: 76,
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            Text(
              '¿Seguro que quieres salir\nde la operación?',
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
            const SizedBox(height: 42),
            CustomButton(
              text: 'Salir de la operación',
              onTap: () async{
                await ref
                    .read(cambipointCambiarProvider.notifier)
                    .changeOperacionEnProceso(false);
                ref.read(cambipointCambiarProvider.notifier).stopTimer();
                context.pop();
                if (tapUrl.isNotEmpty) {
                  rootNavigatorKey.currentContext?.go(tapUrl);
                  return;
                }

                if (estaModificando) {
                  context.go('/cambipoint-operaciones');
                } else {
                  ref.read(cambipointCambiarProvider.notifier).initData();

                  rootNavigatorKey.currentContext?.go('/cambipoint-cambiar');
                }
              },
              radius: 8,
              height: 58,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 32),
            Center(
              child: GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: Text(
                  'SEGUIR CON LA OPERACIÓN',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color: isDarkMode ? AppColors.green1 : AppColors.green4,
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
