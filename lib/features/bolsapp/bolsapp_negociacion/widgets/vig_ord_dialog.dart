import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/ordenes_vigentes_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/dialog_item.dart';

class VigOrdDialog extends ConsumerWidget {
  const VigOrdDialog({super.key, required this.ordenVigente});

  final OrdenVigente ordenVigente;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return AlertDialog(
      contentPadding:
          const EdgeInsets.only(top: 14, left: 23, right: 9, bottom: 14),
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: 350,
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
                  Text(
                    'Información',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode
                          ? AppColors.secundariosLight02
                          : AppColors.ctaC300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  DialogItem(
                    item: 'Nro de orden',
                    value: ordenVigente.numOrden,
                  ),
                  DialogItem(
                    item: 'C/V',
                    value: ordenVigente.cv == 'C' ? 'Compra' : 'Venta',
                  ),
                  DialogItem(
                    item: 'Valor',
                    value: ordenVigente.valor,
                  ),
                  DialogItem(
                    item: 'Estado',
                    value: ordenVigente.estadoDes,
                  ),
                  DialogItem(
                    item: 'Tipo',
                    value: ordenVigente.tipoDes,
                  ),
                  DialogItem(
                    item: 'Vencimiento',
                    value: ordenVigente.vigencia,
                  ),
                  DialogItem(
                    item: 'Cantidad',
                    value: NumberFormatter.formatString(ordenVigente.cantidad),
                  ),
                  DialogItem(
                    item: 'Moneda',
                    value: ordenVigente.moneda,
                  ),
                  DialogItem(
                    item: 'Precio',
                    value: ordenVigente.precio == -1.0 ||
                            ordenVigente.precio == 0.0
                        ? 'Mercado'
                        : NumberFormatter.format(ordenVigente.precio),
                  ),
                  DialogItem(
                    item: 'Precio Ejecutado',
                    value: NumberFormatter.format(ordenVigente.precEjecutado),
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
