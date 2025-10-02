import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/listado_valores_local_response.dart';

class CardBVL extends ConsumerWidget {
  const CardBVL({
    super.key,
    required this.valorCorebit,
  });

  final ValorCorebit valorCorebit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      constraints: const BoxConstraints(minWidth: 157),
      padding: const EdgeInsets.only(top: 12, left: 12, right: 12, bottom: 10),
      decoration: BoxDecoration(
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 8,
            spreadRadius: 1,
            offset: Offset(0, 1),
          ),
        ],
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Image.network(
              'https://www.grupocoril.com/uploads/sab/dma-sab/${valorCorebit.valor.toLowerCase()}.png',
              fit: BoxFit.cover,
              height: 28,
              width: 28,
              errorBuilder: (context, error, stackTrace) {
                // En caso de error 404 u otro tipo de fallo, cargamos la imagen por defecto
                return Image.network(
                  'https://www.grupocoril.com/uploads/sab/dma-sab/icon-bolsapp-lite.png',
                  fit: BoxFit.cover,
                  height: 28,
                  width: 28,
                );
              },
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 100,
                child: Text(
                  valorCorebit.desValor,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 12 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                valorCorebit.valor,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 10 / 10,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              const Spacer(),
              Text(
                '${valorCorebit.moneda} ${valorCorebit.valor1 == 0 ? '' : NumberFormatter.format(valorCorebit.valor1)}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 16.8 / 14,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 4.5),
                    child: SvgPicture.asset(
                        valorCorebit.variacion.isNegative
                            ? 'assets/icons/arrow_down.svg'
                            : 'assets/icons/chevron_up.svg',
                        width: 12,
                        height: 12,
                        colorFilter: ColorFilter.mode(
                            valorCorebit.variacion.isNegative
                                ? AppColors.estadosError01
                                : AppColors.estadoExito,
                            BlendMode.srcIn)),
                  ),
                  Text(
                    '${valorCorebit.variacion.toStringAsFixed(2)}%',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: valorCorebit.variacion.isNegative
                          ? AppColors.estadosError01
                          : isDarkMode
                              ? AppColors.estadoExito03
                              : AppColors.estadoExito,
                      height: 12 / 12,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
