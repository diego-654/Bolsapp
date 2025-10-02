import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/models/poliza_response.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/provider/poliza_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/dialog_item.dart';

class PolizaDialog extends ConsumerWidget {
  const PolizaDialog({
    super.key,
    required this.poliza,
  });

  final Poliza poliza;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final polizasState = ref.watch(polizasProvider);

    return AlertDialog(
      contentPadding: const EdgeInsets.only(
        top: 12,
        left: 23,
        right: 15,
        bottom: 32,
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 27),
      elevation: 0,
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: Container(
        width: double.maxFinite,
        constraints: const BoxConstraints(
          maxWidth: 361,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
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
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Column(
                children: [
                  if (polizasState.descargaExito)
                    Padding(
                      padding: const EdgeInsets.only(top: 18),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                        ),
                        height: 56,
                        width: double.infinity,
                        constraints: const BoxConstraints(
                          maxWidth: 382,
                        ),
                        decoration: BoxDecoration(
                          color: isDarkMode
                              ? const Color(0xff051E20)
                              : const Color(0xffF5FFF8),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.estadoExito03,
                          ),
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/check_circle.svg',
                              height: 24,
                              width: 24,
                              colorFilter: const ColorFilter.mode(
                                AppColors.estadoExito03,
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(
                              width: 7,
                            ),
                            Flexible(
                              child: Text(
                                'Póliza descargada en PDF con éxito.',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 16.8 / 14,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(
                    height: 8,
                  ),
                  DialogItem(
                    item: 'Fecha',
                    value: poliza.fechaRegistro,
                  ),
                  DialogItem(
                    item: 'Nro. de Poliza',
                    value: poliza.nroPoliza,
                  ),
                  DialogItem(
                    item: 'Tipo de mercado',
                    value: poliza.tipoOperacion,
                  ),
                  DialogItem(
                    item: 'Valor',
                    value: poliza.valor,
                  ),
                  DialogItem(
                    item: 'Operación',
                    value: poliza.fechaEjecucion,
                  ),
                  DialogItem(
                    item: 'Moneda',
                    value: poliza.moneda,
                  ),
                  DialogItem(
                    item: 'Monto operación',
                    value: poliza.montoTotal,
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  Center(
                    child: Container(
                      width: 223,
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.ctaC300,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextButton(
                        onPressed: () {
                          ref
                              .read(polizasProvider.notifier)
                              .descargarPoliza(numeroPoliza: poliza.nroPoliza);
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Descargar Póliza',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.casiBlanco2,
                                height: 16 / 16,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                              ),
                            ),
                            SvgPicture.asset('assets/icons/download_01.svg',
                                width: 24,
                                height: 24,
                                colorFilter: const ColorFilter.mode(
                                    Colors.white, BlendMode.srcIn)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
