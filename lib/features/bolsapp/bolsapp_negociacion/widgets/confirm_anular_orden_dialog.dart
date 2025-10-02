import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/ordenes_vigentes_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ConfirmacionAnularOrdenDialog extends ConsumerWidget {
  const ConfirmacionAnularOrdenDialog({super.key, required this.ordenVigente});
  final OrdenVigente ordenVigente;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappInicioState = ref.watch(bolsappInicioProvider);

    return AlertDialog(
      contentPadding: const EdgeInsets.only(top: 14, left: 23, right: 9),
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: 366,
        height: 180,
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
                    '¿Desea anular la siguiente orden?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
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
                        textButton: 'Anular',
                        functionButton: () {
                          if (bolsappInicioState.modoCambio ==
                              ModoCambio.local) {
                            ref
                                .read(bolsappNegProvider2.notifier)
                                .anularOrdenNacional(
                                    codUUID: ordenVigente.clOrdId ?? '');
                          } else {
                            ref
                                .read(bolsappNegProvider2.notifier)
                                .anularOrdenInternacional(
                                    nord11: ordenVigente.nord11 ?? '',
                                    codUUID: ordenVigente.clOrdId ?? '',
                                    numOrden: ordenVigente.numOrden);
                          }
                          context.pop();
                        },
                      )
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
