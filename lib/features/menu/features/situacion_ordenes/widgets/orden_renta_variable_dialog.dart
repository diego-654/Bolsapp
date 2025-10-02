import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/models/orden_renta_variable_response.dart';
import 'package:sab_bolsapp/features/shared/widgets/dialog_item.dart';

class OrdenRentaVariableDialog extends ConsumerWidget {
  const OrdenRentaVariableDialog({super.key, required this.ordenRentaVariable});

  final OrdenRentaVariable ordenRentaVariable;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return AlertDialog(
      contentPadding: const EdgeInsets.only(top: 14, left: 23, right: 9),
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: Container(
        width: 350,
        padding: const EdgeInsets.only(bottom: 20),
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
                    ordenRentaVariable.valor,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 16.8 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    ordenRentaVariable.emisor,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 14.4 / 12,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  DialogItem(
                    item: 'Nro. de orden',
                    value: ordenRentaVariable.nroOrden,
                  ),
                  DialogItem(
                    item: 'Tipo de inversión',
                    value: ordenRentaVariable.tipoInversion,
                    colorTextValueLight:
                        ordenRentaVariable.tipoInversion == 'Venta'
                            ? AppColors.estadosError01
                            : AppColors.estadoExito,
                    colorTextValueDark:
                        ordenRentaVariable.tipoInversion == 'Venta'
                            ? AppColors.estadosError01
                            : AppColors.estadoExito,
                  ),
                  DialogItem(
                    item: 'Fecha de Registro',
                    value: ordenRentaVariable.fechaRegistro,
                  ),
                  DialogItem(
                    item: 'Fecha de vencimiento',
                    value: ordenRentaVariable.fechaVencimiento,
                  ),
                  DialogItem(
                    item: 'Cantidad',
                    value: ordenRentaVariable.cantidad,
                  ),
                  DialogItem(
                    item: 'Precio',
                    value: ordenRentaVariable.precio,
                  ),
                  DialogItem(
                    item: 'Moneda',
                    value: ordenRentaVariable.moneda == 'USD'
                        ? 'Dólares'
                        : 'Soles',
                  ),
                  DialogItem(
                    item: 'Tipo de mercado',
                    value: ordenRentaVariable.tipoMercado,
                  ),
                  DialogItem(
                    item: 'Refrendo',
                    value: ordenRentaVariable.refrendado,
                    divisor: false,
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
