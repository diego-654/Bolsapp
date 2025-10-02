import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/providers/cambipoint_ctas_bancarias_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/models/cambipoint_lista_favoritos_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/models/cambipoint_toggle_favorito_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/services/cambipoint_favoritos_service.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

final cambipointFavoritosProvider =
    StateNotifierProvider<CambipointFavoritoNotifier, CambipointFavoritoState>(
        (ref) {
  return CambipointFavoritoNotifier(ref);
});

class CambipointFavoritoNotifier
    extends StateNotifier<CambipointFavoritoState> {
  CambipointFavoritoNotifier(this.ref) : super(CambipointFavoritoState());
  final Ref ref;

  initData() {
    state = state.copyWith(
      favoritos: [],
    );
  }

  Future<void> getFavoritos() async {
    ref.read(loaderProvider.notifier).showCambipointLoader();
    await ref.read(bolsappInicioProvider.notifier).buscarPass();
    final String sabCode = ref.read(bolsappInicioProvider).ccli01;
    try {
      state = state.copyWith(
        favoritos: [],
      );
      final ListaFavoritosResponse response =
          await CambipointFavoritosService.getFavoritos(
        sabCode: sabCode,
        transaction: state.tipoFilterSeleccionado?.id == '1'
            ? 'C'
            : state.tipoFilterSeleccionado?.id == '2'
                ? 'V'
                : '',
        bankCode: '',
      );
      state = state.copyWith(
        favoritos:
            state.bancoFilterSeleccionado != null ? [] : response.favoritos,
      );
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(_.message, SnackbarType.info);
    }
    ref.read(loaderProvider.notifier).dismissCambipointLoader();
  }

  Future<void> toggleFavorito(
    String operationNumber,
    String transaction,
    double exchangeRate,
    String originCurrencyCode,
    String currencyOrigin,
    double amountOrigin,
    String destinationCurrencyCode,
    String currencyDestination,
    double amountDestination,
  ) async {
    ref.read(loaderProvider.notifier).showCambipointLoader();
    await ref.read(bolsappInicioProvider.notifier).buscarPass();
    final String sabCode = ref.read(bolsappInicioProvider).ccli01;
    try {
      final ToggleFavoriteResponse response =
          await CambipointFavoritosService.toggleFavorito(
        operationNumber: operationNumber,
        sabCode: sabCode,
        transaction: transaction,
        exchangeRate: exchangeRate,
        originCurrencyCode: originCurrencyCode,
        currencyOrigin: currencyOrigin,
        amountOrigin: amountOrigin,
        destinationCurrencyCode: destinationCurrencyCode,
        currencyDestination: currencyDestination,
        amountDestination: amountDestination,
        originAccountType: 'I',
        originBankCode: 0,
        originBankNameShort: 'SAB',
        originBankNameFull: 'Grupo coril SAB',
        originBankAccountNumber: '0',
        destinationAccountType: 'I',
        destinationBankCode: 0,
        destinationBankNameShort: 'SAB',
        destinationBankNameFull: 'Grupo coril SAB',
        destinationBankAccountNumber: '0',
      );

      if (response.success) {
        await getFavoritos();
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(_.message, SnackbarType.info);
    }
    ref.read(loaderProvider.notifier).dismissCambipointLoader();
  }

  selectBancoFilter(Banco banco) {
    state = state.copyWith(bancoFilterSeleccionado: () => banco);
  }

  selectTipoFilter(Tipo tipo) {
    state = state.copyWith(tipoFilterSeleccionado: () => tipo);
  }

  clearTipoFilter() {
    state = state.copyWith(tipoFilterSeleccionado: () => null);
  }

  clearBancoFilter() {
    state = state.copyWith(bancoFilterSeleccionado: () => null);
  }
}

class CambipointFavoritoState {
  final List<Favorito> favoritos;
  final Favorito? favoritoSeleccionado;
  final Tipo? tipoFilterSeleccionado;
  final Banco? bancoFilterSeleccionado;

  CambipointFavoritoState({
    this.favoritos = const [],
    this.favoritoSeleccionado,
    this.tipoFilterSeleccionado,
    this.bancoFilterSeleccionado,
  });

  List<Tipo> get filtrosTipo {
    return [
      Tipo(
        id: '1',
        nombre: 'COMPRA',
      ),
      Tipo(
        id: '2',
        nombre: 'VENTA',
      ),
    ];
  }

  List<Banco> get filtrosBanco {
    return [
      Banco(
        id: '1',
        nombre: 'Banco BCP',
        icono: 'assets/icons/bcp_logo.png',
      ),
      Banco(
        id: '2',
        nombre: 'Banco Interbank',
        icono: 'assets/icons/interbank_logo.png',
      ),
      Banco(
        id: '3',
        nombre: 'BBVA',
        icono: 'assets/icons/bbva_logo.png',
      ),
      Banco(
        id: '4',
        nombre: 'Scotiabank',
        icono: 'assets/icons/scotiabank_logo.png',
      ),
      Banco(
        id: '5',
        nombre: 'Alfin',
        icono: 'assets/icons/alfin_logo.png',
      ),
    ];
  }

  CambipointFavoritoState copyWith({
    List<Favorito>? favoritos,
    ValueGetter<Tipo?>? tipoFilterSeleccionado,
    ValueGetter<Banco?>? bancoFilterSeleccionado,
  }) {
    return CambipointFavoritoState(
      favoritos: favoritos ?? this.favoritos,
      tipoFilterSeleccionado: tipoFilterSeleccionado != null
          ? tipoFilterSeleccionado()
          : this.tipoFilterSeleccionado,
      bancoFilterSeleccionado: bancoFilterSeleccionado != null
          ? bancoFilterSeleccionado()
          : this.bancoFilterSeleccionado,
    );
  }
}
