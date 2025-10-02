import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/models/listar_favoritos_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/providers/bolsapp_favoritos_provider.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class FavoritoDialog extends ConsumerWidget {
  const FavoritoDialog({super.key, required this.favorito});

  final FavoritoBolsapp favorito;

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
                  Image.network(
                    'https://www.grupocoril.com/uploads/sab/dma-sab/${favorito.valor.toLowerCase().substring(0, favorito.valor.length - 1)}.png',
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
                    favorito.valor,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 16.8 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    favorito.mercado,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 14.4 / 12,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                      ref
                          .read(bolsappNegProvider2.notifier)
                          .chooseValorCorebitFavoritoLocal(
                              valor: favorito.valor,
                              tipoAccion: TipoAccion.comprar);
                    },
                    child: Container(
                      width: double.infinity,
                      height: 58,
                      decoration: BoxDecoration(
                          color: AppColors.estadoExito,
                          borderRadius: BorderRadius.circular(10)),
                      child: const Center(
                        child: Text(
                          'COMPRAR',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                            height: 16 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                      ref
                          .read(bolsappNegProvider2.notifier)
                          .chooseValorCorebitFavoritoLocal(
                              valor: favorito.valor,
                              tipoAccion: TipoAccion.vender);
                    },
                    child: Container(
                      width: double.infinity,
                      height: 58,
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: AppColors.secundariosSec201, width: 1.3),
                          borderRadius: BorderRadius.circular(10)),
                      child: const Center(
                        child: Text(
                          'VENDER',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.secundariosSec201,
                            height: 16 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  GestureDetector(
                    onTap: () {
                      ref
                          .read(bolsappFavoritoProvider.notifier)
                          .eliminarFavorito(favorito);
                      context.pop();
                    },
                    child: Text(
                      'Quitar de favoritos',
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        decorationColor: isDarkMode
                            ? AppColors.secundariosSec205
                            : AppColors.estadosError01,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: isDarkMode
                            ? AppColors.secundariosSec205
                            : AppColors.estadosError01,
                        height: 16 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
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
