import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/providers/bolsapp_favoritos_provider.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/widgets/card_fav.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/widgets/favorito_dialog.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class BolsappFavScreen extends ConsumerStatefulWidget {
  const BolsappFavScreen({super.key});

  @override
  BolsappFavScreenState createState() => BolsappFavScreenState();
}

class BolsappFavScreenState extends ConsumerState<BolsappFavScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(bolsappFavoritoProvider.notifier).initData();
      ref.read(bolsappFavoritoProvider.notifier).getListadoFavoritos();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappFavoritoState = ref.watch(bolsappFavoritoProvider);

    return Scaffold(
      appBar: CustomMenuBar(
        onBack: () {
          context.go('/bolsapp-home');
        },
        text: 'Mis favoritos',
      ),
      body: Container(
        decoration: BoxDecoration(
            color: isDarkMode
                ? AppColors.primariosDarkPri4
                : AppColors.casiBlanco2,
            border: isDarkMode
                ? null
                : const Border(
                    top: BorderSide(
                        color: AppColors.primarioLight, width: 0.5))),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.only(
                    left: 16, right: 16, top: 24, bottom: 24),
                child: Column(
                  children: [
                    Text(
                        'Seguimiento en tiempo real de una\nacción de tu interes.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        )),
                    const SizedBox(
                      height: 25,
                    ),
                    ListView.separated(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        separatorBuilder: (context, index) {
                          return const SizedBox(
                            height: 20,
                          );
                        },
                        itemBuilder: (context, index) {
                          final fav =
                              bolsappFavoritoState.favoritosBolsapp[index];
                          return CardFav(
                            functionInfo: () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return FavoritoDialog(
                                    favorito: fav,
                                  );
                                },
                              );
                            },
                            functionDetalle: () {
                              ref
                                  .read(bolsappNegProvider2.notifier)
                                  .chooseValorCorebitFavoritoLocal(valor: fav.valor);
                            },
                            favoritoBolsapp: fav,
                          );
                        },
                        itemCount:
                            bolsappFavoritoState.favoritosBolsapp.length),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
