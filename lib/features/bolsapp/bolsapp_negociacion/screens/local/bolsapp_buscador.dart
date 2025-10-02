import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/valor_card_bolsapp_local.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_buscador_local.dart';
import 'package:visibility_detector/visibility_detector.dart';

class BolsappBuscadorLocalScreen extends ConsumerStatefulWidget {
  const BolsappBuscadorLocalScreen({super.key});

  @override
  BolsappBuscadorLocalScreenState createState() =>
      BolsappBuscadorLocalScreenState();
}

class BolsappBuscadorLocalScreenState
    extends ConsumerState<BolsappBuscadorLocalScreen> {
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(bolsappNegProvider2.notifier).initDataBuscador();
      obtenerListado();
    });
  }

  autoUpdate() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      obtenerListado();
    });
  }

  obtenerListado() async {
    await ref
        .read(bolsappNegProvider2.notifier)
        .getListadoValoresBolsappLocal();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  stopTimer() {
    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappNegState = ref.watch(bolsappNegProvider2);

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Buscador BVL',
        onBack: () {
          context.pop();
        },
      ),
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
      body: VisibilityDetector(
        key: const Key('buscador - local'),
        onVisibilityChanged: (VisibilityInfo info) {
          if (info.visibleFraction > 0) {
            autoUpdate();
            // print("El widget es visible: ${info.visibleFraction * 100}%");
          } else {
            // print("El widget no es visible");
            stopTimer();
          }
        },
        child: CustomScrollView(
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
                      valorBuscado: bolsappNegState.valorBuscadoLocal,
                      onChangedValorBuscado: (valorBuscado) {
                        ref
                            .read(bolsappNegProvider2.notifier)
                            .changeValorBuscadoLocal(valorBuscado);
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
                  return ValorCardBolsapp(
                    location: () {
                      ref
                          .read(bolsappNegProvider2.notifier)
                          .changeValorNegociacionLocal(
                              bolsappNegState.valoresCorebitLocal[index]);
                      context.push(
                          '/bolsapp-compra-venta-local/detalle-valor-local');
                    },
                    valorCorebit: bolsappNegState.valoresCorebitLocal[index],
                  );
                },
                separatorBuilder: (context, index) {
                  return const SizedBox(
                    height: 16,
                  );
                },
                itemCount: bolsappNegState.valoresCorebitLocal.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
