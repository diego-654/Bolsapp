import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/models/acreedor_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/dialog_item.dart';

class AcreedorDialog extends ConsumerWidget {
  const AcreedorDialog({super.key, required this.acreedor});

  final Acreedor acreedor;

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
                    acreedor.nombre,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 16.8 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  Text(
                    acreedor.nemonico,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  DialogItem(
                    item: 'Precio de compra CTD',
                    value: acreedor.valorCompra,
                  ),
                  DialogItem(
                    item: 'Cantidad Acciones',
                    value: acreedor.cantidadAcciones,
                  ),
                  DialogItem(
                    item: 'Valor de negociación',
                    value: acreedor.valorNegociacion,
                  ),
                  DialogItem(
                    item: 'Valor actual',
                    value: acreedor.valorActual,
                  ),
                  DialogItem(
                    item: 'Valor al vencimiento',
                    value: acreedor.valorVencimiento,
                  ),
                  DialogItem(
                    item: 'Fecha de ejecución',
                    value: acreedor.fechaEjecucion,
                  ),
                  DialogItem(
                    item: 'Fecha de vencimiento',
                    value: acreedor.fechaVencimiento,
                  ),
                  DialogItem(
                    item: 'TEM',
                    value: acreedor.tem,
                  ),
                  DialogItem(
                    item: 'Póliza de compra al contado',
                    value: acreedor.polizaCompraContado,
                  ),
                  DialogItem(
                    item: 'Póliza de compra a plazo',
                    value: acreedor.polizaVentaPlazo,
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
