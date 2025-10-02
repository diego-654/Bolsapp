import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/models/acciones_response.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/services/acciones_service.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

final accionesProvider =
    StateNotifierProvider<AccionesNotifier, AccionesState>((ref) {
  return AccionesNotifier(ref);
});

class AccionesNotifier extends StateNotifier<AccionesState> {
  AccionesNotifier(this.ref) : super(AccionesState());
  final Ref ref;

  initData() {
    state = state.copyWith(
      accionData: () => null,
    );
  }

  getAcciones() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final Portafolio? portafolio = await PortafoliosService().getPortafolio();
      TipoMoneda tipoMoneda = ref.read(monedaProvider).tipoMoneda;

      final AccionesResponse response = await AccionesService.getAcciones(
        codigoCliente: portafolio?.codigoSab ?? '',
        moneda: tipoMoneda == TipoMoneda.pen ? 'SOL' : 'USD',
      );

      if (response.success) {
        state = state.copyWith(
          accionData: () => response.data,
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

class AccionesState {
  final AccionData? accionData;

  AccionesState({this.accionData});

  AccionesState copyWith({ValueGetter<AccionData?>? accionData}) =>
      AccionesState(
        accionData: accionData != null ? accionData() : this.accionData,
      );
}
