import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/find_cartera_val_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_portafolio/provider/bolsapp_portafolio_provider.dart';

class PieChartSample2 extends ConsumerStatefulWidget {
  const PieChartSample2({super.key});

  @override
  PieChartSample2State createState() => PieChartSample2State();
}

class PieChartSample2State extends ConsumerState<PieChartSample2> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final bolsappPortafolioState = ref.watch(bolsappPortafolioProvider);

    return AspectRatio(
      aspectRatio: 1.3,
      child: PieChart(
        PieChartData(
          borderData: FlBorderData(
            show: false,
          ),
          sectionsSpace: 0,
          centerSpaceRadius: 90,
          sections: showingSections(bolsappPortafolioState.valoresCartera,
              bolsappPortafolioState.listaColores),
        ),
      ),
    );
  }

  List<PieChartSectionData> showingSections(
      List<ValorCartera> valoresCartera, List<Color> listaColores) {
    return List.generate(valoresCartera.length, (i) {
      final item = valoresCartera[i];
      const fontSize = 15.0;
      const radius = 60.0;
      const shadows = [Shadow(color: Colors.black, blurRadius: 2)];

      final double percentage = item.porcentaje;

      return PieChartSectionData(
        color: listaColores.isEmpty ? Colors.transparent : listaColores[i],
        value: percentage,
        title: '${percentage.toStringAsFixed(1)}%',
        radius: radius,
        titleStyle: TextStyle(
          fontSize: percentage < 3
              ? percentage < 1
                  ? 1
                  : 8
              : fontSize,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          shadows: shadows,
        ),
      );
    });
  }
}
