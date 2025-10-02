import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/models/renta_fija_response.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/services/renta_fija_service.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

final rentaFijaProvider =
    StateNotifierProvider<RentaFijaNotifier, RentaFijaState>((ref) {
  return RentaFijaNotifier(ref);
});

class RentaFijaNotifier extends StateNotifier<RentaFijaState> {
  RentaFijaNotifier(this.ref) : super(RentaFijaState());
  final Ref ref;

  initData() {
    state = state.copyWith(rentaFijaData: () => null);
  }

  getRentaFija() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final Portafolio? portafolio = await PortafoliosService().getPortafolio();
      TipoMoneda tipoMoneda = ref.read(monedaProvider).tipoMoneda;

      final RentaFijaResponse response = await RentaFijaService.getRentaFija(
        codigoCliente: portafolio?.codigoSab ?? '',
        moneda: tipoMoneda == TipoMoneda.pen ? 'SOL' : 'USD',
      );

      if (response.success) {
        state = state.copyWith(
          rentaFijaData: () => response.data,
        );
      } else {
        if (response.data == null) {
          ref
              .read(snackbarProvider.notifier)
              .showSnackbar(response.msg ?? '', SnackbarType.info);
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

class RentaFijaState {
  final RentaFijaData? rentaFijaData;

  RentaFijaState({
    this.rentaFijaData,
  });

  RentaFijaState copyWith({ValueGetter<RentaFijaData?>? rentaFijaData}) =>
      RentaFijaState(
        rentaFijaData:
            rentaFijaData != null ? rentaFijaData() : this.rentaFijaData,
      );
}
