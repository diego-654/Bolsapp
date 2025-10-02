import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/widget/app_bar_bolsapp.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/widget/card_bvl.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/widget/card_favoritos.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/widget/card_valor_cartera.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/widget/chart_bvl.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/widget/mis_saldos_info.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/widget/tipo_cambio_bolsapp.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:visibility_detector/visibility_detector.dart';

class BolsappHomeScreen extends ConsumerStatefulWidget {
  const BolsappHomeScreen({super.key});

  @override
  BolsappHomeScreenState createState() => BolsappHomeScreenState();
}

class BolsappHomeScreenState extends ConsumerState<BolsappHomeScreen> {
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await ref.read(loaderProvider.notifier).showLoader();
      await obtenerHome();
      await Future.delayed(const Duration(seconds: 1), () async {
        await ref.read(loaderProvider.notifier).dismissLoader();
      });
    });
  }

  autoUpdate() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      obtenerHome();
    });
  }

  obtenerHome() async {
    await ref.read(bolsappInicioProvider.notifier).funcionHome();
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
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final bolsappInicioState = ref.watch(bolsappInicioProvider);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/home');
      },
      child: Scaffold(
        appBar: const AppBarBolsapp(
          location: '/home',
        ),
        body: VisibilityDetector(
          key: const Key('home'),
          onVisibilityChanged: (VisibilityInfo info) {
            if (info.visibleFraction > 0) {
              autoUpdate();
              // print("El widget es visible: ${info.visibleFraction * 100}%");
            } else {
              // print("El widget no es visible");
              stopTimer();
            }
          },
          child: Container(
            color: isDarkMode
                ? AppColors.primariosDarkPri4
                : AppColors.casiBlanco2,
            child: CustomScrollView(
              slivers: [
                const TipoCambioCard(),
                SliverPadding(
                  padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 16, vertical: 16),
                  sliver: SliverToBoxAdapter(
                    child: SizedBox(
                      height: 95,
                      child: ListView.separated(
                        itemBuilder: (context, index) {
                          final valor =
                              bolsappInicioState.valoresCorebit[index];

                          return CardBVL(valorCorebit: valor);
                        },
                        scrollDirection: Axis.horizontal,
                        itemCount: bolsappInicioState.valoresCorebit.length,
                        separatorBuilder: (context, index) {
                          return const SizedBox(
                            width: 8,
                          );
                        },
                      ),
                    ),
                  ),
                ),
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Container(
                    decoration: BoxDecoration(
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x0B18561A),
                            offset: Offset(0, -2),
                            blurRadius: 12,
                            spreadRadius: 0,
                          ),
                        ],
                        color: isDarkMode
                            ? AppColors.primariosDarkPri4
                            : AppColors.grisesLightgray07,
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(26),
                            topRight: Radius.circular(26))),
                    padding: const EdgeInsets.only(
                      left: 21,
                      right: 19,
                      top: 24,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const MisSaldosInfo(),
                        const SizedBox(
                          height: 24,
                        ),
                        const CardValorCartera(),
                        const SizedBox(
                          height: 24,
                        ),
                        const CardFavoritos(),
                        const SizedBox(
                          height: 24,
                        ),
                        Text(
                          'Índice S&P&BVL PERU GENERAL',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 24 / 20,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        ChartBVL(
                          indicesBVL: bolsappInicioState.indicesBVL,
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
