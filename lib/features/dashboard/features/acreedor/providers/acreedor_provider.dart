import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/models/acreedor_response.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/services/acreedor_service.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

final acreedorProvider =
    StateNotifierProvider<AcreedorNotifier, AcreedorState>((ref) {
  return AcreedorNotifier(ref);
});

class AcreedorNotifier extends StateNotifier<AcreedorState> {
  AcreedorNotifier(this.ref) : super(AcreedorState());
  final Ref ref;

  initData() {
    state = state.copyWith(acreedores: []);
  }

  getAcreedor() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final Portafolio? portafolio = await PortafoliosService().getPortafolio();
      TipoMoneda tipoMoneda = ref.read(monedaProvider).tipoMoneda;

      final AcreedorResponse response = await AcreedorService.getAcreedor(
        codigoCliente: portafolio?.codigoSab ?? '',
        moneda: tipoMoneda == TipoMoneda.pen ? 'SOL' : 'USD',
      );

      if (response.success) {
        state = state.copyWith(
          acreedores: response.data,
        );
      } else {
        if (response.data != null &&
            response.data!.isEmpty &&
            response.msg != null) {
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
}

class AcreedorState {
  final List<Acreedor> acreedores;

  AcreedorState({
    this.acreedores = const [],
  });

  AcreedorState copyWith({
    List<Acreedor>? acreedores,
  }) =>
      AcreedorState(
        acreedores: acreedores ?? this.acreedores,
      );
}
