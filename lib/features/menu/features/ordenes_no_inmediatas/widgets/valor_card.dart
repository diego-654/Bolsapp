import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/models/valor_negociacion_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ValorCard extends ConsumerWidget {
  const ValorCard({
    super.key,
    required this.valorNegociacion,
    required this.location,
  });

  final Function location;
  final ValorNegociacion valorNegociacion;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return GestureDetector(
      onTap: () {
        location();
      },
      child: Container(
        height: 60,
        width: double.infinity,
        padding: const EdgeInsets.only(left: 0, right: 6),
        decoration: const BoxDecoration(
          color: Colors.transparent,
          border: Border(
            bottom: BorderSide(
              color: AppColors.primarioLight, // Color del borde inferior
              width: 0.8, // Ancho del borde inferior
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Image.network(
                valorNegociacion.urlImage,
                fit: BoxFit.cover,
                height: 36,
                width: 36,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    valorNegociacion.titulo,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 18 / 15,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  Text(
                    valorNegociacion.emisor,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 14.4 / 12,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${valorNegociacion.tipoMoneda == 'SOL' ? 'S/.' : 'US\$'}   ${valorNegociacion.precioActual}',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 18 / 15,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                // const SizedBox(
                //   height: 6,
                // ),
                // Text(
                //   'PENDIENTE%',
                //   style: TextStyle(
                //     fontSize: 12,
                //     fontWeight: FontWeight.w500,
                //     color: switchState.isDarkMode
                //         ? Colors.white
                //         : AppColors.estadoExito,
                //     height: 12 / 12,
                //     leadingDistribution: TextLeadingDistribution.even,
                //   ),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
