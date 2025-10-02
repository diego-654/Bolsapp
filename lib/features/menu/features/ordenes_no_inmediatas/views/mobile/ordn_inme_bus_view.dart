import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/providers/ordn_inme_provider.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/valor_card.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_buscador_local.dart';

class OrdNInmeBusMobileView extends ConsumerStatefulWidget {
  const OrdNInmeBusMobileView({super.key});

  @override
  OrdNInmeBusMobileViewState createState() => OrdNInmeBusMobileViewState();
}

class OrdNInmeBusMobileViewState extends ConsumerState<OrdNInmeBusMobileView> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      if (ref.read(ordnInmeProvider).tipoAccion == null) {
        context.go('/ord-no-inme/ingreso');
      } else {
        ref.read(ordnInmeProvider.notifier).initData();
        ref.read(ordnInmeProvider.notifier).obtenerNegociacionValores();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final ordnInmeState = ref.watch(ordnInmeProvider);

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Buscador BVL',
        onBack: () {
          AppRouter.pop('/ord-no-inme/ingreso');
        },
      ),
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                top: 24,
                bottom: 24,
              ),
              child: Column(
                children: [
                  InputBuscadorLocal(
                    valorBuscado: ordnInmeState.valorBuscado,
                    onChangedValorBuscado: (valorBuscado) {
                      ref
                          .read(ordnInmeProvider.notifier)
                          .changeValorBuscado(valorBuscado);
                    },
                  )
                ],
              ),
            ),
          ),
          // DecoratedSliver(
          //   decoration: BoxDecoration(
          //     color:
          //         switchState.isDarkMode ? Colors.transparent : Colors.white,
          //   ),
          //   sliver: SliverPadding(
          //     padding: const EdgeInsetsDirectional.symmetric(
          //         horizontal: 16, vertical: 24),
          //     sliver: SliverToBoxAdapter(
          //       child: SizedBox(
          //         height: 35,
          //         child: ListView(
          //             // itemExtent: 150,
          //             scrollDirection: Axis.horizontal,
          //             children: [
          //               FiltroHorizontal(
          //                   seleccionado: ordnInmeState.filtroBuscador,
          //                   option: 'Todos',
          //                   changeOption: () {
          //                     ref
          //                         .read(ordnInmeProvider.notifier)
          //                         .changeFiltroBuscador('Todos');
          //                   }),
          //               const SizedBox(
          //                 width: 8,
          //               ),
          //               FiltroHorizontal(
          //                   seleccionado: ordnInmeState.filtroBuscador,
          //                   option: 'Más compradas',
          //                   changeOption: () {
          //                     ref
          //                         .read(ordnInmeProvider.notifier)
          //                         .changeFiltroBuscador('Más compradas');
          //                   }),
          //               const SizedBox(
          //                 width: 8,
          //               ),
          //               FiltroHorizontal(
          //                   seleccionado: ordnInmeState.filtroBuscador,
          //                   option: 'Soles',
          //                   changeOption: () {
          //                     ref
          //                         .read(ordnInmeProvider.notifier)
          //                         .changeFiltroBuscador('Soles');
          //                   }),
          //               const SizedBox(
          //                 width: 8,
          //               ),
          //               FiltroHorizontal(
          //                   seleccionado: ordnInmeState.filtroBuscador,
          //                   option: 'Dólares',
          //                   changeOption: () {
          //                     ref
          //                         .read(ordnInmeProvider.notifier)
          //                         .changeFiltroBuscador('Dólares');
          //                   }),
          //               const SizedBox(
          //                 width: 8,
          //               ),
          //               FiltroHorizontal(
          //                   seleccionado: ordnInmeState.filtroBuscador,
          //                   option: 'Más vendidas',
          //                   changeOption: () async {
          //                     ref
          //                         .read(ordnInmeProvider.notifier)
          //                         .changeFiltroBuscador('Más vendidas');
          //                   }),
          //               const SizedBox(
          //                 width: 8,
          //               ),
          //               FiltroHorizontal(
          //                   seleccionado: ordnInmeState.filtroBuscador,
          //                   option: 'Mejores dividendos',
          //                   changeOption: () async {
          //                     ref
          //                         .read(ordnInmeProvider.notifier)
          //                         .changeFiltroBuscador('Mejores dividendos');
          //                   }),
          //             ]),
          //       ),
          //     ),
          //   ),
          // ),

          SliverPadding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 16,
              vertical: 0,
            ),
            sliver: SliverList.separated(
              itemBuilder: (context, index) {
                return ValorCard(
                  location: () {
                    ref.read(ordnInmeProvider.notifier).changeValorNegociacion(
                        ordnInmeState.valoresNegociacion[index]);
                    AppRouter.push('/ord-no-inme/ingreso-orden');
                  },
                  valorNegociacion: ordnInmeState.valoresNegociacion[index],
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(
                  height: 16,
                );
              },
              itemCount: ordnInmeState.valoresNegociacion.length,
            ),
          ),
        ],
      ),
    );
  }
}
