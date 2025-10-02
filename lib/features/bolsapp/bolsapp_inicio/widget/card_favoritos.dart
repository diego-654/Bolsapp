import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/providers/bolsapp_favoritos_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardFavoritos extends ConsumerStatefulWidget {
  const CardFavoritos({
    super.key,
  });

  @override
  CardFavoritosState createState() => CardFavoritosState();
}

class CardFavoritosState extends ConsumerState<CardFavoritos> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(bolsappFavoritoProvider.notifier).initData();
      ref
          .read(bolsappFavoritoProvider.notifier)
          .getListadoFavoritos(withloader: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappFavoritoState = ref.watch(bolsappFavoritoProvider);

    return Container(
      height: 187,
      width: double.infinity,
      padding: const EdgeInsets.only(left: 40, top: 14, right: 40, bottom: 25),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x24000000), // Color de la sombra con opacidad
            offset: Offset(0, 1), // Desplazamiento en x e y
            blurRadius: 10, // Radio de desenfoque
            spreadRadius: 0, // Extensión de la sombra
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 11),
                child: SvgPicture.asset('assets/icons/heart.svg',
                    height: 20,
                    width: 20,
                    colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.secundariosSec08
                            : AppColors.primario300,
                        BlendMode.srcIn)),
              ),
              Text(
                'FAVORITOS',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 18 / 15,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ],
          ),
          const Spacer(),
          if (bolsappFavoritoState.favoritosBolsapp.isEmpty) ...[
            Text(
              'Actualmente no tienes ningún valor agregado a favoritos. ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: isDarkMode ? Colors.white : AppColors.primario300,
                height: 18 / 15,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                context.push('/bolsapp-compra-venta-local/buscador-local');
              },
              child: Container(
                height: 50,
                width: 228,
                padding:
                    const EdgeInsets.symmetric(horizontal: 31, vertical: 10),
                decoration: BoxDecoration(
                    border: Border.all(color: AppColors.coloresBolsapp01),
                    borderRadius: BorderRadius.circular(8)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset('assets/icons/plus_circle.svg',
                        height: 24,
                        width: 24,
                        colorFilter: const ColorFilter.mode(
                            AppColors.coloresBolsapp01, BlendMode.srcIn)),
                    const Spacer(),
                    Text(
                      'Agregar favoritos',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: isDarkMode
                            ? Colors.white
                            : AppColors.coloresBolsapp01,
                        height: 18 / 15,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            )
          ] else ...[
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Image.network(
                    'https://www.grupocoril.com/uploads/sab/dma-sab/${bolsappFavoritoState.favoritosBolsapp[0].valor.toLowerCase().substring(0, bolsappFavoritoState.favoritosBolsapp[0].valor.length - 1)}.png',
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Text(
                          bolsappFavoritoState.favoritosBolsapp[0].mercado,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 12 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                      Text(
                        bolsappFavoritoState.favoritosBolsapp[0].valor,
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
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Text(
                  'Variación:',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 14.4 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                SvgPicture.asset(
                    bolsappFavoritoState
                            .favoritosBolsapp[0].variacionporc.isNegative
                        ? 'assets/icons/arrow_down.svg'
                        : 'assets/icons/chevron_up.svg',
                    width: 14,
                    height: 14,
                    colorFilter: ColorFilter.mode(
                        bolsappFavoritoState
                                .favoritosBolsapp[0].variacionporc.isNegative
                            ? AppColors.estadosError01
                            : AppColors.estadoExito,
                        BlendMode.srcIn)),
                Text(
                  '${NumberFormatter.format(bolsappFavoritoState.favoritosBolsapp[0].variacionporc)} %',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: bolsappFavoritoState
                            .favoritosBolsapp[0].variacionporc.isNegative
                        ? AppColors.estadosError01
                        : AppColors.estadoExito,
                    height: 12 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Text(
                  'Último precio: ${bolsappFavoritoState.favoritosBolsapp[0].precultimo != '0' ? NumberFormatter.formatString(bolsappFavoritoState.favoritosBolsapp[0].precultimo) : ''}',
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
            const Spacer(),
            GestureDetector(
              onTap: () {
                context.go('/bolsapp-favoritos');
              },
              child: Container(
                height: 40,
                width: 150,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                    border: Border.all(color: AppColors.coloresBolsapp01),
                    borderRadius: BorderRadius.circular(8)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset('assets/icons/plus_circle.svg',
                        height: 24,
                        width: 24,
                        colorFilter: const ColorFilter.mode(
                            AppColors.coloresBolsapp01, BlendMode.srcIn)),
                    const Spacer(),
                    Text(
                      'Mostrar más',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: isDarkMode
                            ? Colors.white
                            : AppColors.coloresBolsapp01,
                        height: 18 / 15,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            )
          ]
        ],
      ),
    );
  }
}
