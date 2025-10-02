import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/models/listar_favoritos_response.dart';

class CardFav extends ConsumerWidget {
  const CardFav({
    super.key,
    required this.functionInfo,
    required this.functionDetalle,
    required this.favoritoBolsapp,
  });

  final Function functionInfo;
  final Function functionDetalle;
  final FavoritoBolsapp favoritoBolsapp;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      height: 120,
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F000000),
            blurRadius: 12,
            spreadRadius: 0.8,
            offset: Offset(0, 0.8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Image.network(
                  'https://www.grupocoril.com/uploads/sab/dma-sab/${favoritoBolsapp.valor.toLowerCase().substring(0, favoritoBolsapp.valor.length - 1)}.png',
                  fit: BoxFit.cover,
                  height: 28,
                  width: 28,
                  errorBuilder: (context, error, stackTrace) {
                    // En caso de error 404 u otro tipo de fallo, cargamos la imagen por defecto
                    return Image.network(
                      'https://financialmodelingprep.com/image-stock/${favoritoBolsapp.valor.toUpperCase().substring(0, favoritoBolsapp.valor.length - 1)}.png',
                      fit: BoxFit.cover,
                      height: 28,
                      width: 28,
                      errorBuilder: (context, error, stackTrace) {
                        return Image.network(
                          'https://www.grupocoril.com/uploads/sab/dma-sab/icon-bolsapp-lite.png',
                          fit: BoxFit.cover,
                          height: 28,
                          width: 28,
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
                      favoritoBolsapp.mercado,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 12 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(
                      favoritoBolsapp.valor
                          .substring(0, favoritoBolsapp.valor.length - 1),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 10 / 10,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  functionInfo();
                },
                child: SvgPicture.asset('assets/icons/three_dots.svg',
                    height: 24,
                    width: 24,
                    colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.secundariosSec08
                            : AppColors.coloresBolsapp01,
                        BlendMode.srcIn)),
              ),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              Text(
                'Variación: ',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 14.4 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              SvgPicture.asset(
                  favoritoBolsapp.variacionporc.isNegative
                      ? 'assets/icons/arrow_down.svg'
                      : 'assets/icons/chevron_up.svg',
                  width: 14,
                  height: 14,
                  colorFilter: ColorFilter.mode(
                      favoritoBolsapp.variacionporc.isNegative
                          ? AppColors.estadosError01
                          : AppColors.estadoExito,
                      BlendMode.srcIn)),
              Text(
                ' ${NumberFormatter.format(favoritoBolsapp.variacionporc)} %',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: favoritoBolsapp.variacionporc.isNegative
                      ? AppColors.estadosError01
                      : AppColors.estadoExito,
                  height: 12 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ],
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {
              functionDetalle();
            },
            child: Row(
              children: [
                Text(
                  'Último precio: ${favoritoBolsapp.precultimo != '0' ? NumberFormatter.formatString(favoritoBolsapp.precultimo) : ''}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 14.4 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const Spacer(),
                Text(
                  'Ver detalle',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode
                        ? AppColors.tabsBolsapp
                        : AppColors.coloresBolsapp01,
                    height: 12 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                SvgPicture.asset('assets/icons/chevron_right_icon.svg',
                    width: 22,
                    height: 22,
                    colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.tabsBolsapp
                            : AppColors.coloresBolsapp01,
                        BlendMode.srcIn))
              ],
            ),
          ),
        ],
      ),
    );
  }
}
