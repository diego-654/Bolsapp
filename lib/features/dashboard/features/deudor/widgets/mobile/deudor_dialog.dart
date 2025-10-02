import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/models/deudor_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/dialog_item.dart';

class DeudorDialog extends ConsumerWidget {
  const DeudorDialog({
    super.key,
    required this.reporteDeudor,
  });

  final ReporteDeuda reporteDeudor;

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
      content: SizedBox(
        width: 350,
        height: 600,
        child: Column(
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
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 14),
                child: Column(
                  children: [
                    Text(
                      reporteDeudor.emisor,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 16.8 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    Text(
                      reporteDeudor.valor,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    DialogItem(
                      item: 'Precio de venta cont.',
                      value: reporteDeudor.precioVenta,
                    ),
                    DialogItem(
                      item: 'Cantidad de acciones',
                      value: reporteDeudor.cantidadAcciones,
                    ),
                    DialogItem(
                      item: 'Valor de negociación',
                      value: reporteDeudor.valorNegociacion,
                    ),
                    DialogItem(
                      item: 'Valor actual',
                      value: reporteDeudor.valorActual,
                    ),
                    DialogItem(
                      item: 'Valor de vencimiento',
                      value: reporteDeudor.valorVencimiento,
                    ),
                    DialogItem(
                      item: 'Fecha de ejecución',
                      value: reporteDeudor.fechaEjecucion,
                    ),
                    DialogItem(
                      item: 'Fecha de vencimiento',
                      value: reporteDeudor.fechaVencimiento,
                    ),
                    DialogItem(
                      item: 'Tasa de cobertura',
                      value: reporteDeudor.tasaCobertura,
                    ),
                    DialogItem(
                      item: 'Póliza de compra contado',
                      value: reporteDeudor.polizaCompraContado,
                    ),
                    DialogItem(
                      item: 'Póliza de venta a plazo',
                      value: reporteDeudor.polizaVentaPlazo,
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
