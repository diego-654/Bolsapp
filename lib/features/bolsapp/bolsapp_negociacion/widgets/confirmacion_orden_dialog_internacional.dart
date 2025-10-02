import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/confirmacion_orden_dialog_2_internacional.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ConfirmacionOrdenDialogInternacional extends ConsumerWidget {
  const ConfirmacionOrdenDialogInternacional({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappNegState = ref.watch(bolsappNegProvider2);

    return AlertDialog(
      contentPadding: const EdgeInsets.only(top: 14, left: 23, right: 9),
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: 366,
        height: 220,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: SvgPicture.asset('assets/icons/x_circle_fondos.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                        isDarkMode ? Colors.white : AppColors.primario300,
                        BlendMode.srcIn)),
              ),
            ),
            Center(
                child: Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Column(
                children: [
                  const SizedBox(
                    height: 15,
                  ),
                  Text(
                    'El precio ingresado es mayor / menor a 25% con respecto al último precio.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Text(
                    '¿Desea Continuar?',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 35,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ButtonSession(
                          width: 100,
                          height: 40,
                          textButton: 'Cancelar',
                          colorBackground: AppColors.secundariosSec201,
                          fontSize: 14,
                          functionButton: () {
                            context.pop();
                          }),
                      const SizedBox(
                        width: 20,
                      ),
                      ButtonSession(
                          width: 100,
                          height: 40,
                          fontSize: 14,
                          textButton: 'Continuar',
                          functionButton: () {
                            ref
                                .read(bolsappNegProvider2.notifier)
                                .obtenerComisionesInternacional(bolsappNegState.tipoAccion!);
                            context.pop();
                            showDialog(
                              context: context,
                              useRootNavigator: true,
                              useSafeArea: false,
                              builder: (context) {
                                return const ConfirmacionOrdenDialog2Internacional();
                              },
                            );
                          })
                    ],
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
