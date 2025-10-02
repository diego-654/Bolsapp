import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/models/fondos_response.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/services/fondos_services.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

final fondosProvider =
    StateNotifierProvider<FondosNotifier, FondosState>((ref) {
  return FondosNotifier(ref);
});

class FondosNotifier extends StateNotifier<FondosState> {
  FondosNotifier(this.ref) : super(FondosState());
  final Ref ref;

  initData() {
    state = state.copyWith(
      fondos: [],
    );
  }

  getFondos() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final Portafolio? portafolio = await PortafoliosService().getPortafolio();
      TipoMoneda tipoMoneda = ref.read(monedaProvider).tipoMoneda;

      final FondosResponse response = await FondosService.getFondos(
        codigoCliente: portafolio?.codigoSab ?? '',
        moneda: tipoMoneda == TipoMoneda.pen ? 'SOL' : 'USD',
      );

      if (response.success) {
        state = state.copyWith(
          fondos: response.data,
        );
      } else {
        if (response.data != null && response.data!.isEmpty) {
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

class FondosState {
  final List<Fondo> fondos;

  FondosState({
    this.fondos = const [],
  });

  FondosState copyWith({
    List<Fondo>? fondos,
  }) =>
      FondosState(
        fondos: fondos ?? this.fondos,
      );
}
