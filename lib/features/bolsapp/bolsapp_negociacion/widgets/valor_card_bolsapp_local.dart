import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/listado_valores_local_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ValorCardBolsapp extends ConsumerWidget {
  const ValorCardBolsapp({
    super.key,
    required this.valorCorebit,
    required this.location,
  });

  final Function location;
  final ValorCorebit valorCorebit;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappNegState = ref.watch(bolsappNegProvider2);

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
                'https://www.grupocoril.com/uploads/sab/dma-sab/${valorCorebit.valor.toLowerCase()}.png',
                fit: BoxFit.cover,
                height: 36,
                width: 36,
                errorBuilder: (context, error, stackTrace) {
                  // En caso de error 404 u otro tipo de fallo, cargamos la imagen por defecto
                  return Image.network(
                    'https://financialmodelingprep.com/image-stock/${valorCorebit.valor.toUpperCase()}.png',
                    fit: BoxFit.cover,
                    height: 36,
                    width: 36,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.network(
                        'https://www.grupocoril.com/uploads/sab/dma-sab/icon-bolsapp-lite.png',
                        fit: BoxFit.cover,
                        height: 36,
                        width: 36,
                      );
                    },
                  );
                },
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    valorCorebit.valor,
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
                    valorCorebit.desValor,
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
                  '${bolsappNegState.valorBuscadoLocal == '' ? valorCorebit.moneda : valorCorebit.desMoneda} ${valorCorebit.valor1 == 0 ? '' : NumberFormatter.format(valorCorebit.valor1)}',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 18 / 15,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(
                  height: 6,
                ),
                Text(
                  '${valorCorebit.variacion == 0 ? '' : NumberFormatter.format(valorCorebit.variacion)}%',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: valorCorebit.variacion.isNegative
                        ? AppColors.estadosError01
                        : AppColors.estadoExito,
                    height: 12 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
