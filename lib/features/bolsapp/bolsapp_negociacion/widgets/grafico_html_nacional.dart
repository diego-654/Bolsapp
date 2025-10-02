import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter/services.dart' show rootBundle;

class GraficoNacionalContainer extends ConsumerStatefulWidget {
  const GraficoNacionalContainer({super.key});

  @override
  GraficoContainerState createState() => GraficoContainerState();
}

enum TypeChart { lineal, candle }

class GraficoContainerState extends ConsumerState<GraficoNacionalContainer> {
  WebViewController? controller;
  bool isHtmlLoaded = false;
  TypeChart typeChart = TypeChart.lineal;
  Timer? _timer;

  final Set<Factory<OneSequenceGestureRecognizer>> gestureRecognizers = {
    Factory(() => EagerGestureRecognizer())
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadHtmlFromAssets();
    });
  }

  int convertirFecha(String fechaString) {
    // Reemplazar la 'T' por espacio y eliminar la coma al final si existe
    String fechaFormateada =
        fechaString.replaceAll('T', ' ').replaceAll(',', '');

    // Crear DateTime a partir del string sin convertir a UTC
    DateTime fecha = DateTime.parse(fechaFormateada);
    // print('Fecha convertida: $fecha');

    // Retornar timestamp en segundos
    return fecha.millisecondsSinceEpoch ~/ 1000;
  }

  String convertirTimestamp(int timestamp) {
    // Crear DateTime a partir del timestamp en segundos
    DateTime fecha =
        DateTime.fromMillisecondsSinceEpoch(timestamp * 1000, isUtc: true);

    // Formatear la fecha a string en el formato ISO 8601
    return fecha.toIso8601String();
  }

  Future<void> _loadHtmlFromAssets() async {
    try {
      String fileHtml = typeChart == TypeChart.candle
          ? await rootBundle.loadString('assets/html/candleChart.html')
          : await rootBundle.loadString('assets/html/lineChart.html');
      controller = WebViewController()
        ..clearCache()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..addJavaScriptChannel(
          'Flutter',
          onMessageReceived: (JavaScriptMessage message) async {
            sendChartColors();
            final interval = message.message;
            // print("log $typeChart");
            typeChart == TypeChart.candle
                ? await getCandleChartData(interval)
                : await getAreaChartData(interval);
            autoUpdate(interval);
          },
        )
        ..addJavaScriptChannel(
          'ChartType',
          onMessageReceived: (JavaScriptMessage message) async {
            final type = message.message;
            if ((type == 'Vela' && typeChart != TypeChart.candle) ||
                (type != 'Vela' && typeChart != TypeChart.lineal)) {
              setState(() {
                typeChart =
                    type == 'Vela' ? TypeChart.candle : TypeChart.lineal;
              });

              // print('tipo de chart: $type, $typeChart');

              await _loadHtmlFromAssets();
            } else {
              // print('time: $type');
              // final data = jsonDecode(message.message) as List<dynamic>;
              // for (var element in data) {
              // final timestamp = element['time'];
              // final date = convertirTimestamp(timestamp);
              // print('time: $date');
              // }
            }
            // Load the appropriate HTML file based on the selected chart type
          },
        )
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageFinished: (String url) {
              // Aplicar los colores después de que el WebView se haya cargado
              sendChartColors();
            },
          ),
        )
        ..loadHtmlString(fileHtml);
      setState(() {});
    } catch (e) {
      print("Grafico: Error loading HTML: $e");
    }
  }

  sendChartColors() async {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    // Define el color basado en el modo
    String backgroundColorContainer = isDarkMode ? "#060D27" : "white";
    String textColorContainer = !isDarkMode ? "#060D27" : "white";

    String selectedColorButtons = isDarkMode ? "#F3F3FA" : "#14205B";
    String unselectedColorButtons = !isDarkMode ? "#F3F3FA" : "#14205B";

    controller?.runJavaScript(
        "changeContainerColor('$backgroundColorContainer', '$textColorContainer')");

    controller?.runJavaScript(
        "changeButtonColors('$selectedColorButtons', '$unselectedColorButtons')");
    setState(() {}); // Recarga el estado una vez que el controller está listo
  }

  getAreaChartData(String interval) async {
    ref.read(loaderProvider.notifier).showLoader();
    setState(() {
      isHtmlLoaded = false;
    });
    final bolsnegateState = ref.read(bolsappNegProvider2);
    // Llama al provider para obtener los datos
    await ref.read(bolsappNegProvider2.notifier).getGraficoAreaNacionalData(
          valor: bolsnegateState.indicadorValorCorebit?.valor ?? '',
          resolution: interval, // Resolución del botón seleccionado
        );

    // Obtiene los datos actualizados
    final graficoAreaData =
        ref.read(bolsappNegProvider2).graficoAreaNacionalData;
    final data = <Map<String, dynamic>>[];

    for (var dataPoint in graficoAreaData) {
      data.add({
        "time": convertirFecha(DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
            .format(dataPoint.timestamp)),
        "value": dataPoint.value,
      });
    }
    if (bolsnegateState.indicadorValorCorebit?.valor1 != 0) {
      data.add({
        "time": convertirFecha(
            DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").format(DateTime.now())),
        "value": bolsnegateState.indicadorValorCorebit?.valor1,
      });
    }

    String jsonString = jsonEncode(data);
    // print("Enviando datos para el intervalo: $interval");
    controller
        ?.runJavaScript("updateChartFromFlutter('$interval', '$jsonString')");
    setState(() {
      isHtmlLoaded = true;
    });
    ref.read(loaderProvider.notifier).dismissLoader();
  }

  getCandleChartData(String interval) async {
    ref.read(loaderProvider.notifier).showLoader();

    setState(() {
      isHtmlLoaded = false;
    });

    final bolsnegateState = ref.read(bolsappNegProvider2);

    // Llama al provider para obtener los datos
    await ref.read(bolsappNegProvider2.notifier).getGraficoVelaNacionalData(
          valor: bolsnegateState.indicadorValorCorebit?.valor ?? '',
          resolution: interval, // Resolución del botón seleccionado
        );

    // Obtiene los datos actualizados
    final graficoCandleData =
        ref.read(bolsappNegProvider2).graficoVelaNacionalData;
    final data = <Map<String, dynamic>>[];

    for (var dataPoint in graficoCandleData) {
      data.add({
        "time": convertirFecha(DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
            .format(dataPoint.timestamp)),
        "close": dataPoint.close,
        "open": dataPoint.open,
        "high": dataPoint.high,
        "low": dataPoint.low,
      });
    }

    if (bolsnegateState.indicadorValorCorebit?.valor1 != 0) {
      data.add({
        "time": convertirFecha(
            DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").format(DateTime.now())),
        "close": bolsnegateState.indicadorValorCorebit?.valor1,
        "open": bolsnegateState.indicadorValorCorebit?.valor1,
        "high": bolsnegateState.indicadorValorCorebit?.valor1,
        "low": bolsnegateState.indicadorValorCorebit?.valor1,
      });
    }

    String jsonString = jsonEncode(data);
    // print("Enviando datos para el intervalo: $interval");
    controller
        ?.runJavaScript("updateChartFromFlutter('$interval', '$jsonString')");
    setState(() {
      isHtmlLoaded = true;
    });
    ref.read(loaderProvider.notifier).dismissLoader();
  }

  void autoUpdate(String interval) {
    int intervalDuration;

    switch (interval) {
      case "5m":
        intervalDuration = 5;
        break;
      case "15m":
        intervalDuration = 15;
        break;
      case "1h":
        intervalDuration = 60;
        break;
      case "4h":
        intervalDuration = 240;
        break;
      case "1d":
        intervalDuration = 1440;
        break;
      default:
        intervalDuration = 5;
        break;
    }

    // Cancel any existing timer before starting a new one
    _timer?.cancel();

    // Create a periodic timer to call the update functions
    _timer = Timer.periodic(Duration(minutes: intervalDuration), (timer) {
      if (typeChart == TypeChart.candle) {
        getCandleChartData(interval);
      } else {
        getAreaChartData(interval);
      }
    });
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
    final bolsappNegState = ref.watch(bolsappNegProvider2);
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    return Stack(
      children: [
        SizedBox(
          height: 260,
          child: controller == null
              ? const Center(
                  child:
                      CircularProgressIndicator()) // Muestra un loader mientras carga
              : Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: VisibilityDetector(
                    key: Key(
                        '${bolsappNegState.valorInternational?.symbol01}-grafico-internacional'),
                    onVisibilityChanged: (VisibilityInfo info) {
                      if (info.visibleFraction > 0) {
                        // print("El widget es visible: ${info.visibleFraction * 100}%");
                      } else {
                        // print("El widget no es visible");
                        stopTimer();
                      }
                    },
                    child: WebViewWidget(
                      controller: controller!,
                      gestureRecognizers: gestureRecognizers,
                    ),
                  ),
                ),
        ),
        if (!isHtmlLoaded)
          Container(
            color: isDarkMode ? AppColors.cardDark : Colors.white,
            height: 260,
          ),
      ],
    );
  }
}
