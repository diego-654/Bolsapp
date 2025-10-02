import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/card_heart_favorito.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/grafico_html_nacional.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:visibility_detector/visibility_detector.dart';

class BolsappDetalleLocalScreen extends ConsumerStatefulWidget {
  const BolsappDetalleLocalScreen({super.key});

  @override
  BolsappDetalleLocalScreenState createState() =>
      BolsappDetalleLocalScreenState();
}

class BolsappDetalleLocalScreenState
    extends ConsumerState<BolsappDetalleLocalScreen> {
  String detalleOpcion = 'Tecnico';
  bool tooltipIndicadores = false;
  bool tooltipLineasProfundidad = false;
  Timer? _timer;

  changeDetalleOpcion(String opcion) {
    setState(() {
      detalleOpcion = opcion;
    });
  }

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      obtenerValor();
    });
  }

  autoUpdate() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      obtenerValor();
    });
  }

  obtenerValor() async {
    await ref.read(bolsappNegProvider2.notifier).getDetalleValorLocal();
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
      resizeToAvoidBottomInset: true,
      appBar: CustomMenuBar(
        text: 'Detalle de Valor',
        onBack: () {
          context.pop();
        },
      ),
      bottomNavigationBar: VisibilityDetector(
        key: const Key('detalle - local'),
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
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.appBarDark : Colors.white,
          ),
          padding: EdgeInsets.only(
            left: 30,
            right: 30,
            top: 20,
            bottom: 19 + MediaQuery.of(context).padding.bottom,
          ),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () async {
                    ref
                        .read(bolsappNegProvider2.notifier)
                        .changeTipoAccion(TipoAccion.comprar);
                    ref
                        .read(bolsappNegProvider2.notifier)
                        .changeOrdenAccion(OrdenAccion.enviar);
                    final bool horarioDMA = await ref
                        .read(bolsappNegProvider2.notifier)
                        .horarioDMALocal();
                    if (horarioDMA) {
                      routerMobile.push(
                          '/bolsapp-compra-venta-local/ingreso-orden-local');
                    }
                  },
                  child: Container(
                    height: 52,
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
                          height: 19.2 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                width: 30,
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () async {
                    ref
                        .read(bolsappNegProvider2.notifier)
                        .changeTipoAccion(TipoAccion.vender);
                    ref
                        .read(bolsappNegProvider2.notifier)
                        .changeOrdenAccion(OrdenAccion.enviar);
                    final bool horarioDMA = await ref
                        .read(bolsappNegProvider2.notifier)
                        .horarioDMALocal();
                    if (horarioDMA) {
                      routerMobile.push(
                          '/bolsapp-compra-venta-local/ingreso-orden-local');
                    }
                  },
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.secundariosSec201,
                        )),
                    child: const Center(
                      child: Text(
                        'VENDER',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.secundariosSec201,
                          height: 19.2 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          color:
              isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
          border: Border(
            top: BorderSide(
              color: isDarkMode ? Colors.transparent : AppColors.griseslight,
              width: 2.0,
            ),
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 16, vertical: 10),
              sliver: DecoratedSliver(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: isDarkMode ? AppColors.cardDark : Colors.white),
                sliver: SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.only(
                        left: 16, right: 16, top: 16, bottom: 16),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: Image.network(
                                'https://www.grupocoril.com/uploads/sab/dma-sab/${bolsappNegState.valorCorebit?.valor.toLowerCase()}.png',
                                fit: BoxFit.cover,
                                height: 36,
                                width: 36,
                                errorBuilder: (context, error, stackTrace) {
                                  // En caso de error 404 u otro tipo de fallo, cargamos la imagen por defecto
                                  return Image.network(
                                    'https://financialmodelingprep.com/image-stock/${bolsappNegState.valorCorebit?.valor.toUpperCase()}.png',
                                    fit: BoxFit.cover,
                                    height: 36,
                                    width: 36,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.network(
                                        'https://www.grupocoril.com/uploads/sab/dma-sab/icon-bolsapp-lite.png',
                                        fit: BoxFit.cover,
                                        height: 36,
                                        width: 36,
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
                                    bolsappNegState
                                            .indicadorValorCorebit?.valor ??
                                        '',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: isDarkMode
                                          ? Colors.white
                                          : AppColors.primario300,
                                      height: 19.2 / 16,
                                      leadingDistribution:
                                          TextLeadingDistribution.even,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Text(
                                    bolsappNegState
                                            .indicadorValorCorebit?.desValor ??
                                        '',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: isDarkMode
                                          ? Colors.white
                                          : AppColors.primario300,
                                      height: 14.4 / 12,
                                      leadingDistribution:
                                          TextLeadingDistribution.even,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${bolsappNegState.indicadorValorCorebit?.moneda ?? ''} ${bolsappNegState.indicadorValorCorebit?.valor1 == 0 ? '' : NumberFormatter.format(bolsappNegState.indicadorValorCorebit?.valor1)}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.primario300,
                                    height: 19.2 / 16,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${bolsappNegState.indicadorValorCorebit?.variacion == 0 ? '' : NumberFormatter.format(bolsappNegState.indicadorValorCorebit?.variacion)}%',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: (bolsappNegState
                                                .indicadorValorCorebit
                                                ?.variacion
                                                .isNegative ??
                                            false)
                                        ? AppColors.estadosError01
                                        : AppColors.estadoExito,
                                    height: 12 / 12,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  bolsappNegState.indicadorValorCorebit
                                          ?.horaOperacion ??
                                      '',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.primario300,
                                    height: 14.4 / 12,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        CardHeartFavorito(
                            valor: bolsappNegState.valorCorebit?.valor ?? ''),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 16, vertical: 10),
              sliver: DecoratedSliver(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: isDarkMode ? AppColors.cardDark : Colors.white),
                sliver: SliverToBoxAdapter(
                  child: Container(
                    height: 637,
                    padding: const EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: 25,
                    ),
                    child: Stack(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      changeDetalleOpcion('Tecnico');
                                    },
                                    child: Container(
                                      height: 30,
                                      decoration: BoxDecoration(
                                          border: Border(
                                              bottom: BorderSide(
                                                  color: detalleOpcion ==
                                                          'Tecnico'
                                                      ? AppColors.ctaC300
                                                      : AppColors
                                                          .secundariosSec08))),
                                      child: Center(
                                        child: Text(
                                          'Técnico',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w400,
                                            color: isDarkMode
                                                ? detalleOpcion == 'Tecnico'
                                                    ? Colors.white
                                                    : AppColors
                                                        .textNoSeleccionado
                                                : detalleOpcion == 'Tecnico'
                                                    ? AppColors.ctaC300
                                                    : AppColors.primario300,
                                            height: 18 / 15,
                                            leadingDistribution:
                                                TextLeadingDistribution.even,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      changeDetalleOpcion('Grafico');
                                    },
                                    child: Container(
                                      height: 30,
                                      decoration: BoxDecoration(
                                          border: Border(
                                              bottom: BorderSide(
                                                  color: detalleOpcion ==
                                                          'Grafico'
                                                      ? AppColors.ctaC300
                                                      : AppColors
                                                          .secundariosSec08))),
                                      child: Center(
                                        child: Text(
                                          'Gráfico',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w400,
                                            color: isDarkMode
                                                ? detalleOpcion == 'Grafico'
                                                    ? Colors.white
                                                    : AppColors
                                                        .textNoSeleccionado
                                                : detalleOpcion == 'Grafico'
                                                    ? AppColors.ctaC300
                                                    : AppColors.primario300,
                                            height: 18 / 15,
                                            leadingDistribution:
                                                TextLeadingDistribution.even,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            if (detalleOpcion == 'Tecnico') ...[
                              Row(
                                children: [
                                  Text(
                                    'Indicadores',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: isDarkMode
                                          ? Colors.white
                                          : AppColors.primario300,
                                      height: 19.2 / 16,
                                      leadingDistribution:
                                          TextLeadingDistribution.even,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 10),
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          tooltipIndicadores =
                                              !tooltipIndicadores;
                                        });
                                      },
                                      child: SvgPicture.asset(
                                          'assets/icons/info_circle.svg',
                                          height: 22,
                                          width: 22,
                                          colorFilter: ColorFilter.mode(
                                              isDarkMode
                                                  ? AppColors.secundariosSec08
                                                  : AppColors.ctaC300,
                                              BlendMode.srcIn)),
                                    ),
                                  ),
                                  const Spacer(),
                                  SizedBox(
                                    height: 40,
                                    width: 125,
                                    child: TextButton(
                                      onPressed: () {
                                        ref
                                            .read(bolsappNegProvider2.notifier)
                                            .getDetalleValorLocal();
                                      },
                                      style: TextButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          backgroundColor:
                                              AppColors.tipoCambioDark),
                                      child: const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Actualizar',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.estadoExito03,
                                              leadingDistribution:
                                                  TextLeadingDistribution.even,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 5,
                                          ),
                                          Icon(
                                            Icons.refresh,
                                            color: AppColors.estadoExito03,
                                            size: 20,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              const IndicadoresCard(),
                              const SizedBox(
                                height: 16,
                              ),
                              Row(
                                children: [
                                  Text(
                                    'Líneas de profundidad',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: isDarkMode
                                          ? Colors.white
                                          : AppColors.primario300,
                                      height: 19.2 / 16,
                                      leadingDistribution:
                                          TextLeadingDistribution.even,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 10),
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          tooltipLineasProfundidad =
                                              !tooltipLineasProfundidad;
                                        });
                                      },
                                      child: SvgPicture.asset(
                                          'assets/icons/info_circle.svg',
                                          height: 22,
                                          width: 22,
                                          colorFilter: ColorFilter.mode(
                                              isDarkMode
                                                  ? AppColors.secundariosSec08
                                                  : AppColors.ctaC300,
                                              BlendMode.srcIn)),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              if (bolsappNegState.lineasProfundidad != null)
                                const ProfundidadCard(),
                            ],
                            if (detalleOpcion == 'Grafico') ...[
                              const GraficoNacionalContainer()
                            ]
                          ],
                        ),
                        if (tooltipIndicadores)
                          Positioned(
                              top: 18,
                              left: 118,
                              child: TapRegion(
                                onTapOutside: (event) {
                                  setState(() {
                                    tooltipIndicadores = false;
                                  });
                                },
                                child: TooltipContainerIndicadores(
                                  isDarkMode: isDarkMode,
                                ),
                              )),
                        if (tooltipLineasProfundidad)
                          Positioned(
                              top: 288,
                              left: 108,
                              child: TapRegion(
                                onTapOutside: (event) {
                                  setState(() {
                                    tooltipLineasProfundidad = false;
                                  });
                                },
                                child: TooltipContainerLineasProfundidad(
                                  isDarkMode: isDarkMode,
                                ),
                              )),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TooltipContainerIndicadores extends StatelessWidget {
  const TooltipContainerIndicadores({
    super.key,
    required this.isDarkMode,
  });

  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
        border: Border.all(
          color: !isDarkMode ? AppColors.primarioLight : AppColors.griseslight,
          width: 2.0,
        ),
      ),
      padding: const EdgeInsets.only(
        left: 20,
        right: 20,
      ),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: SizedBox(
              height: 20,
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Cierre anterior: ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      TextSpan(
                        text:
                            'Último precio al que se negoció la acción en el día anterior.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 5,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(
                  height: 18,
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Precio máximo: ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      TextSpan(
                        text: 'El precio más alto alcanzado hoy.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 5,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(
                  height: 18,
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Precio mínimo: ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      TextSpan(
                        text: 'El precio más bajo alcanzado hoy.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 5,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(
                  height: 18,
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Precio de referencia: ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      TextSpan(
                        text:
                            'Valor fijado por la BVL como referencia para la acción.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 5,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(
                  height: 18,
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Cantidad negociada: ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      TextSpan(
                        text:
                            'Número total de acciones compradas y vendidas en el día.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 5,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(
              height: 20,
            ),
          ),
        ],
      ),
    );
  }
}

class TooltipContainerLineasProfundidad extends StatelessWidget {
  const TooltipContainerLineasProfundidad({
    super.key,
    required this.isDarkMode,
  });

  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
        border: Border.all(
          color: !isDarkMode ? AppColors.primarioLight : AppColors.griseslight,
          width: 2.0,
        ),
      ),
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 20),
      child: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Mejor compra: ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      TextSpan(
                        text:
                            'Es el precio más alto que los compradores están dispuestos a pagar.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 5,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(
                  height: 18,
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Mejor venta: ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      TextSpan(
                        text:
                            'Es el precio más bajo al que los vendedores están dispuestos a vender.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 5,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(
                  height: 18,
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Cantidad: ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      TextSpan(
                        text:
                            'Representa el número de unidades disponibles a cada precio.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.2 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 5,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProfundidadCard extends ConsumerWidget {
  const ProfundidadCard({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappNegState = ref.watch(bolsappNegProvider2);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                    border: Border(
                        bottom: BorderSide(color: AppColors.primarioLight))),
                child: Container(
                  padding: const EdgeInsets.only(right: 23),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mejor compra',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(
                        height: 7,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            NumberFormatter.format(bolsappNegState
                                .mejorCompraItem?.cantidad
                                .toDouble()),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 16.8 / 14,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          Row(
                            children: [
                              // Padding(
                              //   padding: const EdgeInsets.only(right: 8),
                              //   child: SvgPicture.asset(
                              //       'assets/icons/trend-up-01.svg',
                              //       height: 16,
                              //       width: 16,
                              //       colorFilter: ColorFilter.mode(
                              //           isDarkMode
                              //               ? AppColors.secundariosSec08
                              //               : AppColors.primarioLight,
                              //           BlendMode.srcIn)),
                              // ),
                              Text(
                                '${bolsappNegState.indicadorValorCorebit?.moneda ?? ''} ${bolsappNegState.mejorCompraItem?.precio ?? ''}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.estadoExito,
                                  height: 14.4 / 12,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.only(right: 23, top: 12.5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Cantidad',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.ctaC300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 24.5,
                        ),
                        if (bolsappNegState.lineasProfundidad?.compra != null)
                          ...bolsappNegState.lineasProfundidad!.compra
                              .map((elemento) => Column(
                                    children: [
                                      Text(
                                        NumberFormatter.format(
                                            elemento.cantidad.toDouble()),
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          color: isDarkMode
                                              ? AppColors.textNoSeleccionado
                                              : AppColors.primario300,
                                          height: 14.4 / 12,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                    ],
                                  ))
                              .toList(),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'Compra',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.ctaC300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 24.5,
                        ),
                        if (bolsappNegState.lineasProfundidad?.compra != null)
                          ...bolsappNegState.lineasProfundidad!.compra
                              .map((elemento) => Column(
                                    children: [
                                      Text(
                                        '${bolsappNegState.indicadorValorCorebit?.moneda} ${elemento.precio.toString()}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: isDarkMode
                                              ? Colors.white
                                              : AppColors.primario300,
                                          height: 14.4 / 12,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                    ],
                                  ))
                              .toList(),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          height: 200,
          width: 1,
          color: AppColors.primarioLight,
        ),
        Expanded(
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                    border: Border(
                        bottom: BorderSide(color: AppColors.primarioLight))),
                child: Container(
                  padding: const EdgeInsets.only(left: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Mejor venta',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(
                        height: 7,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              // Padding(
                              //   padding: const EdgeInsets.only(right: 8),
                              //   child: SvgPicture.asset(
                              //       'assets/icons/trend-up-01.svg',
                              //       height: 16,
                              //       width: 16,
                              //       colorFilter: ColorFilter.mode(
                              //           isDarkMode
                              //               ? AppColors.secundariosSec08
                              //               : AppColors.primarioLight,
                              //           BlendMode.srcIn)),
                              // ),
                              Text(
                                '${bolsappNegState.indicadorValorCorebit?.moneda ?? ''} ${bolsappNegState.mejorVentaItem?.precio ?? ''}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.estadosError01,
                                  height: 14.4 / 12,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            NumberFormatter.format(bolsappNegState
                                .mejorVentaItem?.cantidad
                                .toDouble()),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 16.8 / 14,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.only(left: 18, top: 12.5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Venta',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.ctaC300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 24.5,
                        ),
                        if (bolsappNegState.lineasProfundidad?.venta != null)
                          ...bolsappNegState.lineasProfundidad!.venta
                              .map((elemento) => Column(
                                    children: [
                                      Text(
                                        '${bolsappNegState.indicadorValorCorebit?.moneda} ${elemento.precio.toString()}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: isDarkMode
                                              ? Colors.white
                                              : AppColors.primario300,
                                          height: 14.4 / 12,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                    ],
                                  ))
                              .toList(),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'Cantidad',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.ctaC300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 24.5,
                        ),
                        if (bolsappNegState.lineasProfundidad?.venta != null)
                          ...bolsappNegState.lineasProfundidad!.venta
                              .map((elemento) => Column(
                                    children: [
                                      Text(
                                        NumberFormatter.format(
                                            elemento.cantidad.toDouble()),
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          color: isDarkMode
                                              ? AppColors.textNoSeleccionado
                                              : AppColors.primario300,
                                          height: 14.4 / 12,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                    ],
                                  ))
                              .toList(),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class IndicadoresCard extends ConsumerWidget {
  const IndicadoresCard({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappNegState = ref.watch(bolsappNegProvider2);

    return Container(
      height: 204,
      padding: const EdgeInsets.only(top: 16, right: 15, left: 15),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: isDarkMode
              ? AppColors.primariosDarkPri3
              : AppColors.grisesLightgray07),
      child: Column(
        children: [
          ItemIndicador(
              name: 'Cierre anterior',
              value: bolsappNegState.indicadorValorCorebit?.cierreAnterior
                      .toString() ??
                  ''),
          ItemIndicador(
            name: 'Precio máximo',
            value:
                bolsappNegState.indicadorValorCorebit?.precMaximo.toString() ??
                    '',
          ),
          ItemIndicador(
            name: 'Precio mínimo',
            value:
                bolsappNegState.indicadorValorCorebit?.precMinimo.toString() ??
                    '',
          ),
          ItemIndicador(
            name: 'Precio referencia',
            value: bolsappNegState.indicadorValorCorebit?.cierreAnterior
                    .toString() ??
                '',
          ),
          ItemIndicador(
            name: 'Cantidad Negociada',
            value: NumberFormatter.format(
                bolsappNegState.indicadorValorCorebit?.volSesion.toDouble()),
            linea: false,
          ),
        ],
      ),
    );
  }
}

class ItemIndicador extends ConsumerWidget {
  const ItemIndicador({
    super.key,
    required this.name,
    required this.value,
    this.linea = true,
  });

  final String name;
  final String value;
  final bool linea;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Column(
      children: [
        Container(
          height: 30,
          decoration: BoxDecoration(
              border: linea
                  ? const Border(
                      bottom: BorderSide(color: AppColors.primarioLight))
                  : null),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 14.4 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              Text(
                value,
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
        ),
        const SizedBox(
          height: 7.5,
        )
      ],
    );
  }
}
