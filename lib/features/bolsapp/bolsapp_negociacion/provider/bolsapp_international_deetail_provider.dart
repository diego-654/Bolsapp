import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/listado_valores_internacional_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/services/bolsapp_inicio_service.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';

final internationalDetailsCacheProvider = StateNotifierProvider<
  InternationalDetailsCacheNotifier,
  Map<String, ValorInternacionalDetails>>((ref) {
  return InternationalDetailsCacheNotifier();
});

class InternationalDetailsCacheNotifier
  extends StateNotifier<Map<String, ValorInternacionalDetails>> {
  InternationalDetailsCacheNotifier() : super({});

  void addDetail(String symbol, ValorInternacionalDetails detail) {
    state = {...state, symbol: detail};
  }

  Future<ValorInternacionalDetails?> getDetail(String symbol) async {
    // if (state.containsKey(symbol)) {
    //   return state[symbol];
    // }

    try {
      final response = await BolsappInicioService.getValorInternacionalDetails(
        symbol: symbol,
      );
      addDetail(symbol, response);
      return response;
    } on ServiceException catch (e) {
      throw ServiceException('Error: ${e.message}');
    }
  }

  bool containsDetail(String symbol) {
    return !state.containsKey(symbol);
  }
}
