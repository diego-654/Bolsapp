// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/data_historica_internacional.dart';
// import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/data_historica_nacional.dart';

// import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/services/bolsapp_negociacion_service.dart';
// import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
// import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

// // Define your state class
// class GraficoState {
//   final List<GraficoVelaData> graficoAreaData;

//   GraficoState({
//     this.graficoAreaData = const [],
//   });

//   GraficoState copyWith({
//     List<GraficoVelaData>? graficoAreaData,
//   }) {
//     return GraficoState(
//       graficoAreaData: graficoAreaData ?? this.graficoAreaData,
//     );
//   }
// }

// class GraficoNotifier extends StateNotifier<GraficoState> {
//   GraficoNotifier(this.ref) : super(GraficoState());

//   final Ref ref;

//   getGraficoAreaData({
//     required String symbol,
//     required String resolution,
//   }) async {
//     final DateTime fromDate;
//     final DateTime toDate = DateTime.now();

//     try {
//       switch (resolution) {
//         case "5m":
//           resolution = "5";
//           // Mostrar 6 meses (aproximadamente 0.5 año)
//           fromDate = DateTime.now().subtract(const Duration(days: 182));
//           break;
//         case "15m":
//           resolution = "15";
//           // Mostrar 1 año
//           fromDate = DateTime.now().subtract(const Duration(days: 365));
//           break;
//         case "1h":
//           resolution = "60";
//           // Mostrar 2 años
//           fromDate = DateTime.now().subtract(const Duration(days: 730));
//           break;
//         case "4h":
//           resolution = "240";
//           // Mostrar 3 años
//           fromDate = DateTime.now().subtract(const Duration(days: 1095));
//           break;
//         case "1d":
//           resolution = "D";
//           // Mostrar 5 años
//           fromDate = DateTime.now().subtract(const Duration(days: 1825));
//           break;
//         default:
//           resolution = "5";
//           fromDate = DateTime.now().subtract(const Duration(days: 182));
//           break;
//       }
//       final DataHistoryInternacionalResponse response =
//           await BolsappNegociacionService.getDataHistoryInternacional(
//         symbol: symbol,
//         fromDate: fromDate.millisecondsSinceEpoch ~/ 1000,
//         toDate: toDate.millisecondsSinceEpoch ~/ 1000,
//         resolution: resolution,
//       );

//       final List<GraficoVelaData> graficoData = List.generate(response.c.length, (index) {
//         return GraficoVelaData(
//           timestamp: DateTime.fromMillisecondsSinceEpoch(response.t[index] * 1000),
//           open: response.o[index],
//           close: response.c[index],
//           high: response.h[index],
//           low: response.l[index],
//         );
//       });
      
//       state = state.copyWith(
//         graficoAreaData: graficoData,
//       );
//     } on ServiceException catch (e) {
//       ref
//           .read(snackbarProvider.notifier)
//           .showSnackbar(e.message, SnackbarType.info);
//     }
//   }
// }

// // Define your StateNotifierProvider
// final graficoProvider =
//     StateNotifierProvider<GraficoNotifier, GraficoState>((ref) {
//   return GraficoNotifier(ref);
// });
