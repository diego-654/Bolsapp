import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/services/moneda_service.dart';

final monedaProvider =
    StateNotifierProvider<MonedaNotifier, MonedaState>((ref) {
  return MonedaNotifier(ref);
});

class MonedaNotifier extends StateNotifier<MonedaState> {
  MonedaNotifier(this.ref) : super(MonedaState());
  final Ref ref;
  
  initMoneda() async {
    TipoMoneda tipoMoneda = await MonedaService.getMoneda();
    state = state.copyWith(
      tipoMoneda: tipoMoneda,
    );
  }

  switchMoneda() async {
    TipoMoneda newTipoMoneda =
        state.tipoMoneda == TipoMoneda.pen ? TipoMoneda.usd : TipoMoneda.pen;
    await MonedaService.setMoneda(newTipoMoneda);
    state = state.copyWith(
      tipoMoneda: newTipoMoneda,
    );
  }

  setMoneda(TipoMoneda tipoMoneda) async {
    await MonedaService.setMoneda(tipoMoneda);

    state = state.copyWith(
      tipoMoneda: tipoMoneda,
    );
  }
}

class MonedaState {
  final TipoMoneda tipoMoneda;

  MonedaState({
    this.tipoMoneda = TipoMoneda.pen,
  });

  MonedaState copyWith({
    TipoMoneda? tipoMoneda,
  }) =>
      MonedaState(
        tipoMoneda: tipoMoneda ?? this.tipoMoneda,
      );
}
