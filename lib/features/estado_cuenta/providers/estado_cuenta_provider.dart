import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/estado_cuenta/models/generate_eecc_response.dart';
import 'package:sab_bolsapp/features/estado_cuenta/models/listar_meses_response.dart';
import 'package:sab_bolsapp/features/estado_cuenta/services/estado_cuenta_service.dart';
import 'package:sab_bolsapp/features/external/login/models/detalle_usuario_natural_response.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

final estadoCuentaProvider =
    StateNotifierProvider<EstadoCuentaNotifier, EstadoCuentaState>((ref) {
  return EstadoCuentaNotifier(ref);
});

class EstadoCuentaNotifier extends StateNotifier<EstadoCuentaState> {
  EstadoCuentaNotifier(this.ref) : super(EstadoCuentaState());
  final Ref ref;

  LoginService loginService = LoginService();

  initData() async {
    state = state.copyWith(
      dataMeses: [],
      dataMes: () => null,
      enviado: false,
      aceptoTerminos: false,
      cuentaEmail: '',
    );
  }

  listarMeses() async {
    ref.read(loaderProvider.notifier).showLoader();
    try {
      final ListarMesesResponse response =
          await EstadoCuentaService.listarMeses();
      if (response.success) {
        state = state.copyWith(
          dataMeses: response.data,
        );
      } else {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Error', SnackbarType.info);
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
    ref.read(loaderProvider.notifier).dismissLoader();
  }

  generateEECC({bool natural = false}) async {
    ref.read(loaderProvider.notifier).showLoader();

    DetalleUsuarioNatural? userData =
        await loginService.getDetalleUsuarioNatural();

    final Portafolio? portafolio = ref.read(portafolioProvider).portafolio;
    final String? tokenSab = await StorageService.get<String>(
      StorageKeys.tokenSab,
    );

    try {
      final GenerateEeccResponse response =
          await EstadoCuentaService.generateEECC(
        code: portafolio?.codigoSab.toString() ?? '',
        year: state.dataMes?.year.toString() ?? '',
        month: state.dataMes?.codeMonth.toString() ?? '',
        email: userData?.email ?? '',
        token: tokenSab ?? '',
      );
      if (response.payload.estado == true) {
        state = state.copyWith(
          enviado: true,
        );
        ref.read(snackbarProvider.notifier).showSnackbar(
            'Estado enviado con éxito al correo registrado.',
            SnackbarType.successWeb);
      } else {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar(response.mensaje, SnackbarType.info);
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  getDetalleUser() async {
    final detalleUser = await LoginService().getDetalleUsuarioNatural();

    state = state.copyWith(
      cuentaEmail: detalleUser?.email,
    );
  }

  changeDataMes(DataMes dataMes) {
    state = state.copyWith(
      dataMes: () => dataMes,
    );
  }

  changeAceptoTerminos(bool aceptoTerminos) {
    state = state.copyWith(
      aceptoTerminos: aceptoTerminos,
    );
  }
}

class EstadoCuentaState {
  final List<DataMes> dataMeses;
  final DataMes? dataMes;
  final bool enviado;
  final bool aceptoTerminos;
  final String cuentaEmail;

  EstadoCuentaState({
    this.dataMeses = const [],
    this.dataMes,
    this.enviado = false,
    this.aceptoTerminos = false,
    this.cuentaEmail = '',
  });

  bool get buttonDisabled => !aceptoTerminos || dataMes == null;

  EstadoCuentaState copyWith({
    List<DataMes>? dataMeses,
    ValueGetter<DataMes?>? dataMes,
    bool? enviado,
    bool? aceptoTerminos,
    String? cuentaEmail,
  }) =>
      EstadoCuentaState(
        dataMeses: dataMeses ?? this.dataMeses,
        dataMes: dataMes != null ? dataMes() : this.dataMes,
        enviado: enviado ?? this.enviado,
        aceptoTerminos: aceptoTerminos ?? this.aceptoTerminos,
        cuentaEmail: cuentaEmail ?? this.cuentaEmail,
      );
}
