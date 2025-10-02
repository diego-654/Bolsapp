import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/providers/ordn_inme_provider.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/web/card_valores_web.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/web/filtro_valores_web.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/pagination_buttons.dart';

class OrdNInmeBusWebView extends ConsumerStatefulWidget {
  const OrdNInmeBusWebView({super.key});

  @override
  OrdNInmeBusWebViewState createState() => OrdNInmeBusWebViewState();
}

class OrdNInmeBusWebViewState extends ConsumerState<OrdNInmeBusWebView> {
  int cantPages = 30;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(ordnInmeProvider.notifier).initData();
      ref.read(ordnInmeProvider.notifier).obtenerNegociacionValores();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final ordnInmeState = ref.watch(ordnInmeProvider);

    return Scaffold(
      body: Column(
        children: [
          const FiltroValoresWeb(),
          Container(
            decoration: BoxDecoration(
              color: isDarkMode
                  ? AppColors.primariosDarkPri3
                  : AppColors.backgroundDark,
            ),
            height: 44,
            child: Row(
              children: encabezados.map((e) {
                return Expanded(
                  flex: e.flex,
                  child: Center(
                    child: Text(
                      e.label,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.white,
                        height: 12 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 0),
              child: RawScrollbar(
                thumbColor: AppColors.backgroundDark,
                thickness: 10.0, // Grosor de la barra de desplazamiento
                controller: _scrollController,
                radius: const Radius.circular(
                    10.0), // Radio de la barra de desplazamiento
                thumbVisibility:
                    true, // Mostrar siempre la barra de desplazamiento
                trackVisibility:
                    true, // Mostrar siempre la pista de la barra de desplazamiento
                child: CustomScrollView(
                  controller: _scrollController, // Asigna el controlador
                  slivers: [
                    DecoratedSliver(
                      decoration: BoxDecoration(
                        color: isDarkMode
                            ? AppColors.primariosDarkPri4
                            : AppColors.grisesLightgray07,
                      ),
                      sliver: SliverList.builder(
                        itemBuilder: (context, index) {
                          final newIndex = index +
                              (ordnInmeState.currentPage - 1) * cantPages;
                          return ordnInmeState.valoresNegociacion.length >
                                  newIndex
                              ? Center(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    child: CardValoresWeb(
                                      valorNegociacion: ordnInmeState
                                          .valoresNegociacion[newIndex],
                                      onPress: () {
                                        context
                                            .go('/ord-no-inme/ingreso-orden');
                                      },
                                    ),
                                  ),
                                )
                              : null;
                        },
                        itemCount: ordnInmeState.valoresNegociacion.isNotEmpty
                            ? ordnInmeState.valoresNegociacion.length >
                                    cantPages
                                ? cantPages
                                : ordnInmeState.valoresNegociacion.length
                            : 0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: isDarkMode
                  ? AppColors.primariosDarkPri4
                  : AppColors.backgroundDark,
            ),
            child: PaginationCustom(
              paginationControl: PaginationControl(),
              currentPage: ordnInmeState.currentPage,
              totalItems:
                  (ordnInmeState.valoresNegociacion.length / cantPages).ceil(),
              onPageChanged: (page) {
                ref.read(ordnInmeProvider.notifier).changeCurrentPage(page);
              },
            ),
          ),
        ],
      ),
    );
  }
}

List<Encabezado> encabezados = [
  Encabezado(
    label: 'Valor',
    flex: 200,
  ),
  Encabezado(label: 'Precio de compra', flex: 125),
  Encabezado(label: 'Precio de venta', flex: 125),
  Encabezado(label: 'Último precio', flex: 125),
  Encabezado(label: '', flex: 100),
];

class Encabezado {
  String label;
  int flex;

  Encabezado({required this.label, required this.flex,});
}
