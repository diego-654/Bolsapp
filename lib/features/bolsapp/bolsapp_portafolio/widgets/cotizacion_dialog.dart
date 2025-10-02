import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/find_cartera_val_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/dialog_item.dart';

class CotizacionDialog extends ConsumerWidget {
  const CotizacionDialog({super.key, required this.valorCartera});

  final ValorCartera valorCartera;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return AlertDialog(
      contentPadding:
          const EdgeInsets.only(top: 14, left: 23, right: 9, bottom: 25),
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
                  const SizedBox(
                    height: 20,
                  ),
                  Image.network(
                    'https://www.grupocoril.com/uploads/sab/dma-sab/${valorCartera.titulo.toLowerCase()}.png',
                    fit: BoxFit.cover,
                    height: 48,
                    width: 48,
                    errorBuilder: (context, error, stackTrace) {
                      // En caso de error 404 u otro tipo de fallo, cargamos la imagen por defecto
                      return Image.network(
                        'https://www.grupocoril.com/uploads/sab/dma-sab/icon-bolsapp-lite.png',
                        fit: BoxFit.cover,
                        height: 48,
                        width: 48,
                      );
                    },
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Text(
                    valorCartera.titulo,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 16.8 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  DialogItem(
                    item: 'Cantidad',
                    value: NumberFormatter.formatString(
                        valorCartera.cantDisponible),
                  ),
                  DialogItem(
                    item: 'Precio',
                    value: NumberFormatter.formatString(
                        valorCartera.precioMercado),
                  ),
                  DialogItem(
                    item: 'Precio prom:',
                    value: NumberFormatter.formatString(valorCartera.costoReal),
                  ),
                  DialogItem(
                    item: 'Utilidad',
                    value: NumberFormatter.formatString(valorCartera.utilidad),
                  ),
                  DialogItem(
                    item: 'Valor de inversión',
                    value: NumberFormatter.formatString(
                        valorCartera.accionesxprecioMercado),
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
