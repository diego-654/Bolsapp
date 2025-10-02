import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/mis_cuentas/models/mis_cuenta_response.dart';
import 'package:sab_bolsapp/features/mis_cuentas/services/mi_cuenta_service.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

final cuentaProvider =
    StateNotifierProvider<CuentaNotifier, CuentaState>((ref) {
  return CuentaNotifier(ref);
});

class CuentaNotifier extends StateNotifier<CuentaState> {
  CuentaNotifier(this.ref) : super(CuentaState());
  final Ref ref;

  initData() {
    state = state.copyWith(
      misCuentasData: () => null,
    );
  }

  getCuenta({required String tipoMoneda}) async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final Portafolio? portafolio = await PortafoliosService().getPortafolio();

      final MisCuentasResponse response = await MisCuentasService.getCuenta(
        codigoCliente: portafolio?.codigoSab ?? '',
        moneda: tipoMoneda,
      );

      if (response.success) {
        state = state.copyWith(
          misCuentasData: () => response.data,
        );
      } else {
        if (response.data == null && response.msg != null) {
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

  changePreviusScreen(PreviousScreen previousScreen) {
    state = state.copyWith(previousScreen: previousScreen);
  }
}

enum PreviousScreen { dashboard, misCuentasDashboard, misCuentasHome }

class CuentaState {
  final PreviousScreen previousScreen;
  final MisCuentasData? misCuentasData;

  CuentaState(
      {this.previousScreen = PreviousScreen.dashboard, this.misCuentasData});

  CuentaState copyWith({
    PreviousScreen? previousScreen,
    ValueGetter<MisCuentasData?>? misCuentasData,
  }) =>
      CuentaState(
        previousScreen: previousScreen ?? this.previousScreen,
        misCuentasData:
            misCuentasData != null ? misCuentasData() : this.misCuentasData,
      );
}
