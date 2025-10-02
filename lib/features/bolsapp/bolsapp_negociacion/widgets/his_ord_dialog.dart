import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/dialog_item.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/ordenes_historicas_response.dart';

class HisOrdDialog extends ConsumerWidget {
  const HisOrdDialog({super.key, required this.ordenHistorica});

  final OrdenHistorica ordenHistorica;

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
                    value: ordenHistorica.nord11,
                  ),
                  DialogItem(
                    item: 'Vencimiento',
                    value: ordenHistorica.fvto,
                  ),
                  DialogItem(
                    item: 'Operación',
                    value: ordenHistorica.cv == 'C' ? 'Compra' : 'Venta',
                  ),
                  DialogItem(
                    item: 'Valor',
                    value: ordenHistorica.nemonico,
                  ),
                  DialogItem(
                    item: 'Cantidad',
                    value:
                        NumberFormatter.formatString(ordenHistorica.ctit11) ,
                  ),
                  DialogItem(
                    item: 'Tipo',
                    value: ordenHistorica.tipomercado,
                  ),
                  DialogItem(
                    item: 'Cantidad Ejecutada',
                    value:
                        NumberFormatter.formatString(ordenHistorica.cantope),
                  ),
                  DialogItem(
                    item: 'Estado',
                    value: ordenHistorica.cres11,
                  ),
                  DialogItem(
                    item: 'Moneda',
                    value: ordenHistorica.tope11 == 'D' ? 'Dólares' : 'Soles',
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
