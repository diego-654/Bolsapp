import 'dart:async';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/indice_evolucion_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ChartBVL extends ConsumerStatefulWidget {
  const ChartBVL({super.key, required this.indicesBVL});

  final List<IndiceBVL> indicesBVL;

  @override
  ChartBVLState createState() => ChartBVLState();
}

class ChartBVLState extends ConsumerState<ChartBVL> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        ref.read(bolsappInicioProvider.notifier).indicesEvolucion();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final cantidad = ref.watch(bolsappInicioProvider).indiceBVLcantidad;

    return Column(
      children: [
        const SizedBox(
          height: 20,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () {
                ref
                    .read(bolsappInicioProvider.notifier)
                    .changeIndiceBVLCantidad(cantidad: 5);
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  vertical: 4,
                  horizontal: 8,
                ),
                minimumSize: const Size(40, 20),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                backgroundColor: Colors.transparent,
              ),
              child: Text(
                '5 d',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode
                      ? Colors.white
                      : AppColors.primario300
                          .withOpacity(cantidad == 5 ? 1 : 0.5),
                  height: 12 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                ref
                    .read(bolsappInicioProvider.notifier)
                    .changeIndiceBVLCantidad(cantidad: 30);
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  vertical: 4,
                  horizontal: 8,
                ),
                minimumSize: const Size(40, 20),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                backgroundColor: Colors.transparent,
              ),
              child: Text(
                '30 d',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode
                      ? Colors.white
                      : AppColors.primario300
                          .withOpacity(cantidad == 30 ? 1 : 0.5),
                  height: 12 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
            TextButton(
                onPressed: () {
                  ref
                      .read(bolsappInicioProvider.notifier)
                      .changeIndiceBVLCantidad(cantidad: 60);
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 8,
                  ),
                  minimumSize: const Size(40, 20),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  backgroundColor: Colors.transparent,
                ),
                child: Text(
                  '60 d',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode
                        ? Colors.white
                        : AppColors.primario300
                            .withOpacity(cantidad == 60 ? 1 : 0.5),
                    height: 12 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                )),
            TextButton(
                onPressed: () {
                  ref
                      .read(bolsappInicioProvider.notifier)
                      .changeIndiceBVLCantidad(cantidad: 90);
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 8,
                  ),
                  minimumSize: const Size(40, 20),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  backgroundColor: Colors.transparent,
                ),
                child: Text(
                  '90 d',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode
                        ? Colors.white
                        : AppColors.primario300
                            .withOpacity(cantidad == 90 ? 1 : 0.5),
                    height: 12 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                )),
          ],
        ),
        AspectRatio(
          aspectRatio: 1.62,
          child: Padding(
            padding: const EdgeInsets.only(
              right: 18,
              left: 12,
              top: 12,
              bottom: 12,
            ),
            child: LineChart(
              mainData(),
            ),
          ),
        ),
      ],
    );
  }

  Widget bottomTitleWidgets(
      TitleMeta meta, List<DateTime> keyDates, TextStyle style, int index) {
    if (index != -1) {
      return SideTitleWidget(
        axisSide: meta.axisSide,
        child: Text(
          DateFormat('d MMM', 'es_ES')
              .format(keyDates[index]), // Formato de fecha
          style: style,
        ),
      );
    } else {
      return const SizedBox.shrink(); // No muestra nada si no corresponde
    }
  }

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final style = TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 12,
        height: 1,
        color: isDarkMode ? Colors.white : AppColors.primario300);
    String text = value.toInt().toString();

    if (value == meta.max) {
      return Container();
    }

    return Text(text, style: style, textAlign: TextAlign.left);
  }

  LineChartData mainData() {
    final DateTime firstDate = widget.indicesBVL.first.fecha;
    final DateTime lastDate = widget.indicesBVL.last.fecha;
    final int totalDays = lastDate.difference(firstDate).inDays;
    // Selecciona 5 fechas clave para mostrar
    final List<DateTime> keyDates = [
      firstDate,
      firstDate.add(Duration(days: (totalDays * 1 / 4).round())),
      firstDate.add(Duration(days: (totalDays * 2 / 4).round())),
      firstDate.add(Duration(days: (totalDays * 3 / 4).round())),
      lastDate,
    ];

    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final TextStyle style = TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 12,
        height: 14.4 / 12,
        color: isDarkMode ? AppColors.estadosError03 : AppColors.bottomChart);

    // Calcular el intervalo
    final maxPrecio =
        widget.indicesBVL.map((e) => e.precio).reduce((a, b) => a > b ? a : b);
    final minPrecio =
        widget.indicesBVL.map((e) => e.precio).reduce((a, b) => a < b ? a : b);

    // Dividimos el rango total entre 4, ya que queremos 5 títulos (mínimo, 3 intermedios y máximo)
    final interval = (maxPrecio - minPrecio) / 3;

    return LineChartData(
      titlesData: FlTitlesData(
          show: true,
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              interval: 1,
              getTitlesWidget: ((value, meta) {
                // Convertir el valor del eje X a un índice de fecha clave
                final int index = keyDates.indexWhere((date) =>
                    date
                        .difference(widget.indicesBVL.last.fecha)
                        .inDays
                        .toDouble() ==
                    value);

                return bottomTitleWidgets(meta, keyDates, style, index);
              }),
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: leftTitleWidgets,
              reservedSize: 65,
              interval: interval,
            ),
          )),
      borderData: FlBorderData(
        show: false,
      ),
      lineBarsData: [
        LineChartBarData(
          spots: widget.indicesBVL.map((data) {
            final double xValue =
                data.fecha.difference(lastDate).inDays.toDouble();
            return FlSpot(xValue, data.precio.toDouble());
          }).toList(),
          isCurved: true,
          barWidth: 2,
          color: AppColors.coloresBolsapp01,
          isStrokeCapRound: true,
          preventCurveOverShooting: true,
          dotData: const FlDotData(
            show: false,
          ),
          belowBarData: BarAreaData(
            show: true,
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.fromRGBO(2, 166, 237, 0.68),
                Color.fromRGBO(217, 217, 217, 0),
              ],
              stops: [0.0104, 0.9791],
            ),
          ),
        ),
      ],
    );
  }
}
