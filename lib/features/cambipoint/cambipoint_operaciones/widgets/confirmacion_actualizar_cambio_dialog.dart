import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ConfirmacionActualizarCambioDialog extends ConsumerWidget {
  const ConfirmacionActualizarCambioDialog({
    super.key,
    this.operacionId,
  });

  final String? operacionId;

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
        height: 390,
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
            const SizedBox(height: 23),
            Container(
              width: 89,
              height: 89,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color:
                    isDarkMode ? AppColors.greenBackground : AppColors.green15,
              ),
              child: SvgPicture.asset(
                'assets/icons/update-cambio-icon.svg',
                width: 36,
                height: 36,
                colorFilter: ColorFilter.mode(
                  isDarkMode ? AppColors.green1 : AppColors.greenBackground2,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(
              height: 34,
            ),
            Text(
              'Tipo de cambio actualizado',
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
            const SizedBox(height: 33),
            Text(
              'Ten en cuenta que el tipo de cambio puede haber cambiado.',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                fontFamily: 'Inter',
                color: isDarkMode ? Colors.white : AppColors.greenBackground2,
                height: 18 / 16,
                leadingDistribution: TextLeadingDistribution.even,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 42),
            CustomButton(
              text: 'CONTINUAR',
              onTap: () async {
                if (operacionId != null) {
                  await ref
                      .read(cambipointOperacionesProvider.notifier)
                      .setOperacionId(operacionId);
                  await ref
                      .read(cambipointOperacionesProvider.notifier)
                      .verDetalleOperacion();
                  await ref
                      .read(cambipointOperacionesProvider.notifier)
                      .updateCambioUtilizado();
                }
                routerMobile.pop();
                routerMobile.go('/cambipoint-repetir-operacion');
              },
              radius: 8,
              height: 58,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
