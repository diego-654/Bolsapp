import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/login_corebit_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_menu/models/comisionbvl_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_menu/services/bolsapp_menu_services.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

final bolsappMenuProvider =
    StateNotifierProvider<BolsappMenuNotifier, BolsappMenuState>((ref) {
  return BolsappMenuNotifier(ref);
});

class BolsappMenuNotifier extends StateNotifier<BolsappMenuState> {
  BolsappMenuNotifier(this.ref) : super(BolsappMenuState());
  final Ref ref;

  Future<void> getInfoLoginCorebit() async {
    try {
      final infoLoginCorebitStorage =
          await StorageService.get<Map<String, dynamic>>(
        StorageKeys.infoLoginCorebit,
      );

      if (infoLoginCorebitStorage == null) return;

      InfoLoginCorebit infoLoginCorebit =
          InfoLoginCorebit.fromJson(infoLoginCorebitStorage);

      state = state.copyWith(
        infoLoginCorebit: () => infoLoginCorebit,
      );
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }
  }

  Future<void> getComisionesBVL({String? valor}) async {
    try {
      final ComisionBvlResponse response =
          await BolsappMenuService.getComisionesBvl();

      if (response.valid) {
        state = state.copyWith(
            comisionLab: () => response.data[0],
            otraComision: () => response.data[1]);
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }
  }

  descargarTarifario() async {
    try {
      await BolsappMenuService.descargarTarifario(fecha: '261023');

      ref.read(snackbarProvider.notifier).showSnackbar(
          'Tarifario descargada en PDF con éxito', SnackbarType.successWeb);
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }

  descargarReporte({required String value}) async {
    try {
      await BolsappMenuService.descargarReporte(value: value);

      ref.read(snackbarProvider.notifier).showSnackbar(
          'Reporte descargada en PDF con éxito', SnackbarType.successWeb);
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }
}

class BolsappMenuState {
  final InfoLoginCorebit? infoLoginCorebit;
  final InfoComisionBvl? comisionLab;
  final InfoComisionBvl? otraComision;

  BolsappMenuState({
    this.infoLoginCorebit,
    this.comisionLab,
    this.otraComision,
  });

  BolsappMenuState copyWith({
    ValueGetter<InfoLoginCorebit?>? infoLoginCorebit,
    ValueGetter<InfoComisionBvl?>? comisionLab,
    ValueGetter<InfoComisionBvl?>? otraComision,
  }) =>
      BolsappMenuState(
        infoLoginCorebit: infoLoginCorebit != null
            ? infoLoginCorebit()
            : this.infoLoginCorebit,
        comisionLab: comisionLab != null ? comisionLab() : this.comisionLab,
        otraComision: otraComision != null ? otraComision() : this.otraComision,
      );
}
