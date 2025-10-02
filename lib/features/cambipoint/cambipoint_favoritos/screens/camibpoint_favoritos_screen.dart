import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/models/cambipoint_lista_favoritos_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/providers/cambipoint_favoritos_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/widgets/favorito_card.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointFavoritosScreen extends ConsumerStatefulWidget {
  const CambipointFavoritosScreen({super.key});

  @override
  CambipointFavoritosScreenState createState() =>
      CambipointFavoritosScreenState();
}

class CambipointFavoritosScreenState
    extends ConsumerState<CambipointFavoritosScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(cambipointFavoritosProvider.notifier).initData();
      await ref.read(cambipointFavoritosProvider.notifier).getFavoritos();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final cambipointFavoritosState = ref.watch(cambipointFavoritosProvider);
    // print(
    //     'filtro banco: ${cambipointFavoritosState.bancoFilterSeleccionado?.nombre}');
    // print(
    //     'filtro tipo: ${cambipointFavoritosState.tipoFilterSeleccionado?.nombre}');
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/home');
      },
      child: Scaffold(
        appBar: CustomCambipointAppBar(
          canPop: false,
          onBack: () {
            context.go('/home');
          },
          text: 'Mis favoritos',
        ),
        body: Container(
          color: isDarkMode ? AppColors.greenBackground : Colors.white,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(24),
                child: GestureDetector(
                  onTap: () {
                    routerMobile.push('/cambipoint-filtro-favoritos');
                  },
                  child: Container(
                    width: 366,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 11),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.green24,
                      ),
                      color:
                          isDarkMode ? AppColors.greenBackground : Colors.white,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: isDarkMode
                                ? AppColors.greenBackgroundPopup
                                : AppColors.green15,
                          ),
                          padding: const EdgeInsets.all(9),
                          child: SvgPicture.asset(
                            'assets/icons/filter-icon.svg',
                            width: 21,
                            height: 21,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.green14
                                  : AppColors.green18,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        const SizedBox(width: 18),
                        Text(
                          'Filtrar',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.greenBackground2,
                            height: 18 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: 28,
                          height: 28,
                          child: SvgPicture.asset(
                            'assets/icons/arrow_right.svg',
                            width: 7,
                            height: 14,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.green1
                                  : AppColors.greenBackground2,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (cambipointFavoritosState.tipoFilterSeleccionado != null ||
                  cambipointFavoritosState.bancoFilterSeleccionado != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 24, left: 24),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (cambipointFavoritosState.tipoFilterSeleccionado !=
                            null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isDarkMode
                                    ? AppColors.green5
                                    : AppColors.green29,
                              ),
                              color: isDarkMode
                                  ? AppColors.greenBackground
                                  : Colors.white,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  cambipointFavoritosState
                                      .tipoFilterSeleccionado!.nombre,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.greenBackground2,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                GestureDetector(
                                  onTap: () async {
                                    ref
                                        .read(cambipointFavoritosProvider
                                            .notifier)
                                        .clearTipoFilter();
                                    await ref
                                        .read(cambipointFavoritosProvider
                                            .notifier)
                                        .getFavoritos();
                                  },
                                  child: SvgPicture.asset(
                                    'assets/icons/close_icon.svg',
                                    width: 21,
                                    height: 21,
                                    colorFilter: ColorFilter.mode(
                                      isDarkMode
                                          ? AppColors.green2
                                          : AppColors.greenBackground2,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (cambipointFavoritosState.tipoFilterSeleccionado !=
                                null &&
                            cambipointFavoritosState.bancoFilterSeleccionado !=
                                null)
                          const SizedBox(height: 14),
                        if (cambipointFavoritosState.bancoFilterSeleccionado !=
                            null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isDarkMode
                                    ? AppColors.green5
                                    : AppColors.green29,
                              ),
                              color: isDarkMode
                                  ? AppColors.greenBackground
                                  : Colors.white,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  cambipointFavoritosState
                                      .bancoFilterSeleccionado!.nombre,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.greenBackground2,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                GestureDetector(
                                  onTap: () async {
                                    ref
                                        .read(cambipointFavoritosProvider
                                            .notifier)
                                        .clearBancoFilter();
                                    await ref
                                        .read(cambipointFavoritosProvider
                                            .notifier)
                                        .getFavoritos();
                                  },
                                  child: SvgPicture.asset(
                                    'assets/icons/close_icon.svg',
                                    width: 21,
                                    height: 21,
                                    colorFilter: ColorFilter.mode(
                                      isDarkMode
                                          ? AppColors.green2
                                          : AppColors.greenBackground2,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              if (cambipointFavoritosState.favoritos.isNotEmpty)
                Expanded(
                  child: CustomScrollView(
                    shrinkWrap: true,
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.only(
                            bottom: 24, left: 24, right: 24),
                        sliver: SliverList.separated(
                          itemBuilder: (BuildContext context, int index) {
                            final Favorito favorito =
                                cambipointFavoritosState.favoritos[index];
                            return FavoritoCard(
                              isDarkMode: isDarkMode,
                              favorito: favorito,
                              operacionId: favorito.operationNumber,
                              sabCode: favorito.sabCode,
                              tipoCambio: favorito.transaction,
                              amountOrigin: favorito.amountOrigin,
                              amountDestination: favorito.amountDestination,
                              originAccountType: favorito.originAccountType,
                              destinationAccountType:
                                  favorito.destinationAccountType,
                              tieneSaldo: favorito.tieneSaldo,
                              onTap: () async {
                                await ref
                                    .read(
                                        cambipointOperacionesProvider.notifier)
                                    .setOperacionId(favorito.operationNumber);
                                await ref
                                    .read(
                                        cambipointOperacionesProvider.notifier)
                                    .verDetalleOperacion();
                                routerMobile
                                    .push('/cambipoint-operacion-detalle');
                              },
                            );
                          },
                          itemCount: cambipointFavoritosState.favoritos.length,
                          separatorBuilder: (BuildContext context, int index) {
                            return const SizedBox(height: 24);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              if (cambipointFavoritosState.favoritos.isEmpty &&
                      cambipointFavoritosState.bancoFilterSeleccionado ==
                          null ||
                  cambipointFavoritosState.tipoFilterSeleccionado == null)
                const SizedBox(height: 65),
              if (cambipointFavoritosState.favoritos.isEmpty)
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 89,
                        height: 89,
                        padding: const EdgeInsets.all(21),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: isDarkMode
                              ? AppColors.greenBackground2
                              : AppColors.green15,
                        ),
                        child: SvgPicture.asset(
                          'assets/icons/sin-favoritos-icon.svg',
                          width: 48,
                          height: 48,
                          colorFilter: ColorFilter.mode(
                            isDarkMode ? AppColors.green26 : AppColors.green25,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Text(
                        'Por ahora, no tienes operaciones\nfavoritas agregadas.',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Inter',
                          color: isDarkMode
                              ? Colors.white
                              : AppColors.greenBackground2,
                          height: 22 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
