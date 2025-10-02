import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/find_cartera_val_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/login_corebit_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/services/bolsapp_inicio_service.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

List<Color> coloresPortafolio = [
  const Color(0xFF000754),
  const Color(0xFF00A6F2),
  const Color(0xFF00D6F2),
  const Color(0xFF0063FB),
  const Color(0xFF003E72),
  const Color(0xFF00A6CC),
  const Color(0xFF5EA9F2),
  const Color(0xFF554AFF),
  const Color(0xFF006572),
  const Color(0xFF8481E5),
];

final monedaPortafolioProvider =
    StateNotifierProvider<MonedaPortafolioNotifier, MonedaPortafolio>((ref) {
  return MonedaPortafolioNotifier();
});

class MonedaPortafolioNotifier extends StateNotifier<MonedaPortafolio> {
  MonedaPortafolioNotifier() : super(MonedaPortafolio.soles);

  initData() {
    state = MonedaPortafolio.soles;
  }

  void changeMonedaPortafolio(MonedaPortafolio newMoneda) {
    state = newMoneda;
  }
}

final bolsappPortafolioProvider =
    StateNotifierProvider<BolsappPortafolioNotifier, BolsappPortafolioState>(
        (ref) {
  return BolsappPortafolioNotifier(ref);
});

class BolsappPortafolioNotifier extends StateNotifier<BolsappPortafolioState> {
  BolsappPortafolioNotifier(this.ref) : super(BolsappPortafolioState());
  final Ref ref;

  initData() {
    state = state.copyWith(listaColores: [], valoresCartera: []);
  }

  Future<void> findCarteraVal() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final infoLoginCorebitStorage =
          await StorageService.get<Map<String, dynamic>>(
        StorageKeys.infoLoginCorebit,
      );

      if (infoLoginCorebitStorage == null) return;

      InfoLoginCorebit infoLoginCorebit =
          InfoLoginCorebit.fromJson(infoLoginCorebitStorage);

      final FindCarteraValResponse response =
          await BolsappInicioService.findCarteraValCustodio(
              codigoCliente: infoLoginCorebit.ccli01);

      final valoresCartera = response.objeto;

      valoresCartera.sort((a, b) => (b.porcentaje).compareTo(a.porcentaje));
      List<Color> nuevosColores = [];

      for (int i = 0; i < valoresCartera.length; i++) {
        final color = coloresPortafolio[i % coloresPortafolio.length];
        nuevosColores.add(color);
      }

      state = state.copyWith(
        listaColores: nuevosColores,
        valoresCartera: valoresCartera,
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }
}

enum MonedaPortafolio { soles, dolares }

class BolsappPortafolioState {
  final List<ValorCartera> valoresCartera;
  final List<Color> listaColores;

  BolsappPortafolioState(
      {this.valoresCartera = const [], this.listaColores = const []});

  BolsappPortafolioState copyWith({
    List<ValorCartera>? valoresCartera,
    List<Color>? listaColores,
  }) =>
      BolsappPortafolioState(
          valoresCartera: valoresCartera ?? this.valoresCartera,
          listaColores: listaColores ?? this.listaColores);
}
