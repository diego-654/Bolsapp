import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/find_cartera_val_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/widget/app_bar_bolsapp.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_portafolio/provider/bolsapp_portafolio_provider.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_portafolio/widgets/cotizacion_dialog.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_portafolio/widgets/portafolio_pie_chart.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class BolsappPortScreen extends ConsumerStatefulWidget {
  const BolsappPortScreen({super.key});

  @override
  BolsappPortScreenState createState() => BolsappPortScreenState();
}

class BolsappPortScreenState extends ConsumerState<BolsappPortScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(monedaPortafolioProvider.notifier).initData();
      ref.read(bolsappPortafolioProvider.notifier).initData();
      ref.read(bolsappPortafolioProvider.notifier).findCarteraVal();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final monedaPortafolioState = ref.watch(monedaPortafolioProvider);
    final bolsappPortafolioState = ref.watch(bolsappPortafolioProvider);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/bolsapp-home');
      },
      child: Scaffold(
        appBar: const AppBarBolsapp(
          location: '/bolsapp-home',
        ),
        body: Container(
          decoration: BoxDecoration(
              color: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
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
                    left: 16,
                    right: 16,
                    top: 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text('Mis portafolios',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 21.6 / 18,
                              leadingDistribution: TextLeadingDistribution.even,
                            )),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Center(
                        child: Container(
                          width: 291.5,
                          height: 46,
                          decoration: BoxDecoration(
                              color: isDarkMode
                                  ? AppColors.cardDark
                                  : AppColors.griseslight,
                              borderRadius: BorderRadius.circular(16)),
                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    ref
                                        .read(monedaPortafolioProvider.notifier)
                                        .changeMonedaPortafolio(
                                            MonedaPortafolio.soles);
                                  },
                                  child: Container(
                                    height: double.infinity,
                                    decoration: BoxDecoration(
                                        gradient: isDarkMode
                                            ? const LinearGradient(
                                                begin: Alignment.centerLeft,
                                                end: Alignment.centerRight,
                                                transform: GradientRotation(
                                                    269.69 * 3.14159 / 180),
                                                colors: [
                                                  Color(0xFF1D86E7),
                                                  Color(0xFF3DA1EA),
                                                  Color(0xFF3DC0EA),
                                                ],
                                                stops: [0.0, 0.5683, 1.0831],
                                              )
                                            : null,
                                        color: monedaPortafolioState ==
                                                MonedaPortafolio.soles
                                            ? AppColors.primario300
                                            : Colors.transparent,
                                        borderRadius:
                                            BorderRadius.circular(16)),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 8),
                                          child: Container(
                                            height: 28,
                                            width: 28,
                                            decoration: BoxDecoration(
                                                color: monedaPortafolioState ==
                                                        MonedaPortafolio.soles
                                                    ? isDarkMode
                                                        ? AppColors
                                                            .secundariosDark03
                                                        : AppColors
                                                            .primariosDarkPri3
                                                    : isDarkMode
                                                        ? AppColors
                                                            .backgroundDark
                                                        : Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(6)),
                                            child: Center(
                                              child: Text(
                                                'S/',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  color: monedaPortafolioState ==
                                                          MonedaPortafolio.soles
                                                      ? isDarkMode
                                                          ? AppColors.neutros
                                                          : Colors.white
                                                      : isDarkMode
                                                          ? AppColors
                                                              .secundariosSec08
                                                          : AppColors
                                                              .primario300,
                                                  height: 16.8 / 14,
                                                  leadingDistribution:
                                                      TextLeadingDistribution
                                                          .even,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          'Soles',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                            color: monedaPortafolioState ==
                                                    MonedaPortafolio.soles
                                                ? isDarkMode
                                                    ? AppColors.neutros
                                                    : AppColors.neutros
                                                : isDarkMode
                                                    ? AppColors.plomo8
                                                    : AppColors.primario300,
                                            height: 18 / 15,
                                            leadingDistribution:
                                                TextLeadingDistribution.even,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    ref
                                        .read(monedaPortafolioProvider.notifier)
                                        .changeMonedaPortafolio(
                                            MonedaPortafolio.dolares);
                                  },
                                  child: Container(
                                    height: double.infinity,
                                    decoration: BoxDecoration(
                                        gradient: isDarkMode
                                            ? const LinearGradient(
                                                begin: Alignment.centerLeft,
                                                end: Alignment.centerRight,
                                                transform: GradientRotation(
                                                    269.69 * 3.14159 / 180),
                                                colors: [
                                                  Color(0xFF1D86E7),
                                                  Color(0xFF3DA1EA),
                                                  Color(0xFF3DC0EA),
                                                ],
                                                stops: [0.0, 0.5683, 1.0831],
                                              )
                                            : null,
                                        color: monedaPortafolioState ==
                                                MonedaPortafolio.dolares
                                            ? AppColors.primario300
                                            : Colors.transparent,
                                        borderRadius:
                                            BorderRadius.circular(16)),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 8),
                                          child: Container(
                                            height: 28,
                                            width: 28,
                                            decoration: BoxDecoration(
                                                color: monedaPortafolioState ==
                                                        MonedaPortafolio.dolares
                                                    ? isDarkMode
                                                        ? AppColors
                                                            .secundariosDark03
                                                        : AppColors
                                                            .primariosDarkPri3
                                                    : isDarkMode
                                                        ? AppColors
                                                            .backgroundDark
                                                        : Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(6)),
                                            child: Center(
                                              child: Text(
                                                '\$',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                  color: monedaPortafolioState ==
                                                          MonedaPortafolio
                                                              .dolares
                                                      ? isDarkMode
                                                          ? AppColors.neutros
                                                          : Colors.white
                                                      : isDarkMode
                                                          ? AppColors
                                                              .secundariosSec08
                                                          : AppColors
                                                              .primario300,
                                                  height: 16.8 / 14,
                                                  leadingDistribution:
                                                      TextLeadingDistribution
                                                          .even,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          'Dólares',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                            color: monedaPortafolioState ==
                                                    MonedaPortafolio.dolares
                                                ? isDarkMode
                                                    ? AppColors.neutros
                                                    : AppColors.neutros
                                                : isDarkMode
                                                    ? AppColors.plomo8
                                                    : AppColors.primario300,
                                            height: 18 / 15,
                                            leadingDistribution:
                                                TextLeadingDistribution.even,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      if (bolsappPortafolioState.valoresCartera.isNotEmpty)
                        const PieChartSample2(),
                      const SizedBox(
                        height: 30,
                      ),
                      Text(
                        'Cotizaciones',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 21.6 / 18,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 17,
                  vertical: 20,
                ),
                sliver: SliverList.separated(
                  itemBuilder: (context, index) {
                    final valorCartera =
                        bolsappPortafolioState.valoresCartera[index];
                    final color = bolsappPortafolioState.listaColores[index];
                    return ItemCotizacion(
                      valorCartera: valorCartera,
                      colorCartera: color,
                    );
                  },
                  separatorBuilder: (context, index) {
                    return const SizedBox(
                      height: 16,
                    );
                  },
                  itemCount: bolsappPortafolioState.valoresCartera.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ItemCotizacion extends ConsumerWidget {
  const ItemCotizacion(
      {super.key, required this.valorCartera, required this.colorCartera});
  final ValorCartera valorCartera;
  final Color colorCartera;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final monedaPortafolioState = ref.watch(monedaPortafolioProvider);

    return Column(
      children: [
        GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) {
                return CotizacionDialog(
                  valorCartera: valorCartera,
                );
              },
            );
          },
          child: Row(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration:
                    BoxDecoration(shape: BoxShape.circle, color: colorCartera),
              ),
              const SizedBox(
                width: 15,
              ),
              Container(
                height: 31.5,
                width: 1,
                color: AppColors.primarioLight,
              ),
              const SizedBox(
                width: 15,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Image.network(
                  'https://www.grupocoril.com/uploads/sab/dma-sab/${valorCartera.titulo.toLowerCase()}.png',
                  fit: BoxFit.cover,
                  height: 32,
                  width: 32,
                  errorBuilder: (context, error, stackTrace) {
                    // En caso de error 404 u otro tipo de fallo, cargamos la imagen por defecto
                    return Image.network(
                        'https://financialmodelingprep.com/image-stock/${valorCartera.titulo.toUpperCase()}.png',
                        fit: BoxFit.cover,
                        height: 32,
                        width: 32, errorBuilder: (context, error, stackTrace) {
                      return Image.network(
                        'https://www.grupocoril.com/uploads/sab/dma-sab/icon-bolsapp-lite.png',
                        fit: BoxFit.cover,
                        height: 32,
                        width: 32,
                      );
                    });
                  },
                ),
              ),
              SizedBox(
                width: 130,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Text(
                        valorCartera.titulo,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    Text(
                      (valorCartera.monedaAccion == 'Soles' ? 'S/' : '\$') +
                          (NumberFormatter.formatString(
                              valorCartera.precioMercado)),
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 12 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    Row(
                      children: [
                        Container(
                          width: 70 * (valorCartera.porcentaje / 100),
                          height: 4,
                          decoration: BoxDecoration(
                              color: colorCartera,
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          '${NumberFormatter.format(valorCartera.porcentaje)}%',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: colorCartera,
                            height: 12 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Container(
                height: 31.5,
                width: 1,
                color: AppColors.primarioLight,
              ),
              const Spacer(),
              SizedBox(
                width: 90,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Text(
                    monedaPortafolioState == MonedaPortafolio.soles
                        ? 'S/ ${NumberFormatter.formatString(valorCartera.accionesxprecioSoles)}'
                        : '\$ ${NumberFormatter.formatString(valorCartera.accionesxprecioDolares)}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 16.8 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              SvgPicture.asset('assets/icons/info_circle.svg',
                  height: 26,
                  width: 26,
                  colorFilter: ColorFilter.mode(
                      isDarkMode
                          ? AppColors.coloresBolsapp01
                          : AppColors.ctaC300,
                      BlendMode.srcIn)),
            ],
          ),
        ),
        const SizedBox(
          height: 15,
        ),
        Container(
          width: double.infinity,
          height: 1,
          color: AppColors.primarioLight,
        ),
      ],
    );
  }
}
