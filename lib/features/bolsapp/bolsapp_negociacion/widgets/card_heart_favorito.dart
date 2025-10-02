import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/providers/bolsapp_favoritos_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardHeartFavorito extends ConsumerStatefulWidget {
  const CardHeartFavorito({super.key, required this.valor});

  final String valor;

  @override
  CardHeartFavoritoState createState() => CardHeartFavoritoState();
}

class CardHeartFavoritoState extends ConsumerState<CardHeartFavorito> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref
          .read(bolsappFavoritoProvider.notifier)
          .verificarFavorito(valor: widget.valor);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final favoritoBolsapp = ref.watch(bolsappFavoritoProvider).favoritoBolsapp;

    return GestureDetector(
      onTap: () async {
        if (favoritoBolsapp == null) {
          await ref
              .read(bolsappFavoritoProvider.notifier)
              .registrarFavorito(valor: widget.valor);
        } else {
          await ref
              .read(bolsappFavoritoProvider.notifier)
              .eliminarFavorito(favoritoBolsapp, listadoFavoritos: false);
        }
      },
      child: Container(
        width: favoritoBolsapp != null ? 130 : 210,
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 18,),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: favoritoBolsapp != null
                    ? AppColors.riesgoR300
                    : isDarkMode
                        ? AppColors.ctaC300
                        : AppColors.textNoSeleccionado)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              favoritoBolsapp != null ? Icons.favorite : Icons.favorite_border,
              color: favoritoBolsapp != null
                  ? AppColors.riesgoR300
                  : isDarkMode
                      ? AppColors.ctaC300
                      : AppColors.textNoSeleccionado,
              size: 20,
            ),
            Text(
              favoritoBolsapp != null ? 'Favorito' : 'Agregar a favoritos',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: favoritoBolsapp != null
                    ? AppColors.riesgoR300
                    : isDarkMode
                        ? AppColors.ctaC300
                        : AppColors.textNoSeleccionado,
                height: 16.8 / 14,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
