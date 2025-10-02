import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/models/eliminar_favorito_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/models/listar_favoritos_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/models/registrar_favorito_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/services/bolsapp_favoritos_service.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/login_corebit_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

final bolsappFavoritoProvider =
    StateNotifierProvider<BolsappFavoritoNotifier, BolsappFavoritoState>((ref) {
  return BolsappFavoritoNotifier(ref);
});

class BolsappFavoritoNotifier extends StateNotifier<BolsappFavoritoState> {
  BolsappFavoritoNotifier(this.ref) : super(BolsappFavoritoState());
  final Ref ref;

  initData() {
    state = state.copyWith(favoritosBolsapp: []);
  }

  Future<void> getListadoFavoritos({bool withloader = true}) async {
    if (withloader) {
      ref.read(loaderProvider.notifier).showLoader();
    }

    try {
      final codigoCliente = ref.read(bolsappInicioProvider).ccli01;
      final ListarFavoritosResponse response =
          await BolsappFavoritoService.getListadoFavoritos(
              codigoCliente: int.parse(codigoCliente));

      state = state.copyWith(
        favoritosBolsapp: response.data,
      );
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }

    if (withloader) {
      ref.read(loaderProvider.notifier).dismissLoader();
    }
  }

  Future<void> eliminarFavorito(FavoritoBolsapp favoritoBolsapp,
      {bool listadoFavoritos = true}) async {
    try {
      final infoLoginCorebitStorage =
          await StorageService.get<Map<String, dynamic>>(
        StorageKeys.infoLoginCorebit,
      );

      if (infoLoginCorebitStorage == null) return;

      InfoLoginCorebit infoLoginCorebit =
          InfoLoginCorebit.fromJson(infoLoginCorebitStorage);

      final EliminarFavoritoResponse response =
          await BolsappFavoritoService.eliminarFavorito(
              codigoCliente: int.parse(infoLoginCorebit.ccli01),
              idFavorito: favoritoBolsapp.idfav);

      if (response.valid) {
        if (listadoFavoritos) {
          getListadoFavoritos();
        } else {
          verificarFavorito(
              valor: favoritoBolsapp.valor
                  .substring(0, favoritoBolsapp.valor.length - 1));
        }
      }
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Favorito quitado', SnackbarType.info);
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }
  }

  Future<bool> registrarFavorito({String? valor}) async {
    try {
      final codigoCliente = ref.read(bolsappInicioProvider).ccli01;
      final RegistrarFavoritoResponse response =
          await BolsappFavoritoService.registrarFavorito(
              codigoCliente: codigoCliente, valor: valor ?? '');

      if (response.valid) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Favorito registrado', SnackbarType.info);
        verificarFavorito(valor: valor);
        return true;
      }
      return false;
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
      return false;
    }
  }

  Future<void> verificarFavorito({required String? valor}) async {
    try {
      final codigoCliente = ref.read(bolsappInicioProvider).ccli01;
      final ListarFavoritosResponse response =
          await BolsappFavoritoService.getListadoFavoritos(
              codigoCliente: int.parse(codigoCliente));

      FavoritoBolsapp? favoritoBolsapp = response.data.firstWhere(
        (element) =>
            element.valor.substring(0, element.valor.length - 1) == valor,
      );

      state = state.copyWith(
        favoritoBolsapp: () => favoritoBolsapp,
      );
    } catch (_) {
      state = state.copyWith(
        favoritoBolsapp: () => null,
      );
    }
  }
}

class BolsappFavoritoState {
  final List<FavoritoBolsapp> favoritosBolsapp;
  final FavoritoBolsapp? favoritoBolsapp;

  BolsappFavoritoState(
      {this.favoritosBolsapp = const [], this.favoritoBolsapp});

  BolsappFavoritoState copyWith(
          {List<FavoritoBolsapp>? favoritosBolsapp,
          ValueGetter<FavoritoBolsapp?>? favoritoBolsapp}) =>
      BolsappFavoritoState(
        favoritosBolsapp: favoritosBolsapp ?? this.favoritosBolsapp,
        favoritoBolsapp:
            favoritoBolsapp != null ? favoritoBolsapp() : this.favoritoBolsapp,
      );
}
