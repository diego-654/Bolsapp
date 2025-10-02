import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/models/deudor_response.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/services/deudor_service.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

final deudorProvider =
    StateNotifierProvider<DeudorNotifier, DeudorState>((ref) {
  return DeudorNotifier(ref);
});

class DeudorNotifier extends StateNotifier<DeudorState> {
  DeudorNotifier(this.ref) : super(DeudorState());
  final Ref ref;

  initData() {
    state = state.copyWith(
      reporteDeudas: [],
    );
  }

  getReporteDeudas() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final Portafolio? portafolio = await PortafoliosService().getPortafolio();
      TipoMoneda tipoMoneda = ref.read(monedaProvider).tipoMoneda;

      final DeudorResponse response = await DeudorService.getReporteDeudor(
        codigoCliente: portafolio?.codigoSab ?? '',
        moneda: tipoMoneda == TipoMoneda.pen ? 'SOL' : 'USD',
      );

      if (response.success) {
        state = state.copyWith(
          reporteDeudas: response.data,
        );
      } else {
        if (response.data != null &&
            response.data!.isEmpty &&
            response.msg != null) {
          ref
              .read(snackbarProvider.notifier)
              .showSnackbar(response.msg!, SnackbarType.info);
        }
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    } finally {
      ref.read(loaderProvider.notifier).dismissLoader();
    }
  }
}

class DeudorState {
  final List<ReporteDeuda> reporteDeudas;

  DeudorState({
    this.reporteDeudas = const [],
  });

  DeudorState copyWith({
    List<ReporteDeuda>? reporteDeudas,
  }) =>
      DeudorState(
        reporteDeudas: reporteDeudas ?? this.reporteDeudas,
      );
}
