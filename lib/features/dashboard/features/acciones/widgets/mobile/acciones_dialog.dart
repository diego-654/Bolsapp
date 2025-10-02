import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/models/acciones_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/dialog_item.dart';

class AccionDialog extends ConsumerWidget {
  const AccionDialog({super.key, required this.accion});

  final Accion? accion;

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
      content: SizedBox(
        width: 350,
        height: 360,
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
                  Text(
                    accion?.emisor ?? '',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 16.8 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  Text(
                    accion?.titulo ?? '',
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
                    item: 'Última cotización',
                    value: accion?.ultimaCotizacion.toString() ?? '',
                  ),
                  DialogItem(
                    item: 'Costo promedio',
                    value: accion?.costoPromedio.toString() ?? '',
                  ),
                  DialogItem(
                      item: 'Cantidad',
                      value: accion?.cantidadAcciones.toString() ?? ''),
                  DialogItem(
                    item: 'Valor mercado',
                    value: accion?.valorMercado.toString() ?? '',
                  ),
                  DialogItem(
                    item: 'Porcentaje de utilidad',
                    value: accion?.porcentajeUtilidad.toString() ?? '',
                  ),
                  const SizedBox(
                    height: 32,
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
