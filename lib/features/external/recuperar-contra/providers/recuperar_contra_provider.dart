import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/external/login/models/change_password_response.dart';
import 'package:sab_bolsapp/features/external/login/models/envio_codigo_response.dart';
import 'package:sab_bolsapp/features/external/login/models/tipo_documentos_response.dart';
import 'package:sab_bolsapp/features/external/login/models/verificar_codigo_response.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

final recuperarContraProvider =
    StateNotifierProvider<RecuperarContraNotifier, RecuperarContraState>((ref) {
  return RecuperarContraNotifier(ref);
});

class RecuperarContraNotifier extends StateNotifier<RecuperarContraState> {
  RecuperarContraNotifier(this.ref) : super(RecuperarContraState());
  final Ref ref;

  initData() {
    state = state.copyWith(
        numeroDocumento: '',
        tipoDocumento: () => null,
        newPassword: '',
        confirmNewPassword: '',
        check: false,
        codigoVerificado: false);
  }

  listarDocumentosIdentidad() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final TipoDocumentosResponse response =
          await LoginService.obtenerDocumentosIdentidad();

      state = state.copyWith(
        tiposDocumentos: response.data,
        tipoDocumento: () => response.data[0],
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  changeTipoDocumento(TipoDocumento tipoDocumento) {
    state = state.copyWith(
      tipoDocumento: () => tipoDocumento,
    );
  }

  changeNumeroDocumento(String numeroDocumento) async {
    state = state.copyWith(
      numeroDocumento: numeroDocumento,
    );
    if (numeroDocumento.length >= 8) {
      state = state.copyWith(
        check: true,
      );
    } else {
      state = state.copyWith(
        check: false,
      );
    }
  }

  changeTipoDestino(TipoDestino tipoDestino) async {
    state = state.copyWith(
      tipoDestino: tipoDestino,
    );
  }

  enviarCodigo({bool reenviar = false}) async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final EnvioCodigoResponse response = await LoginService.enviarCodigo(
          tipoDocumento: state.tipoDocumento?.codigo,
          numeroDocumento: state.numeroDocumento,
          tipoEnvio:
              state.tipoDestino == TipoDestino.celular ? 'sms' : 'email');
      if (response.success) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Código enviado', SnackbarType.info);
        state = state.copyWith(mensajeVerificarCodigo: response.msg);
        if (!reenviar) {
          AppRouter.push('/recuperar-contra/codigo');
        }
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  verificarCodigo(String codigoInternet) async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final VerificarCodigoResponse response =
          await LoginService.verificarCodigo(
              tipoDocumento: state.tipoDocumento?.codigo,
              numeroDocumento: state.numeroDocumento,
              codigoInternet: codigoInternet);

      if (response.success) {
        state = state.copyWith(codigoVerificado: true);
        AppRouter.go('/recuperar-contra/nueva-contra');
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    } finally {
      ref.read(loaderProvider.notifier).dismissLoader();
    }
  }

  changeNewPassword(String newPassword) {
    state = state.copyWith(
      newPassword: newPassword,
    );
  }

  changeConfirmNewPassword(String confirmNewPassword) {
    state = state.copyWith(
      confirmNewPassword: confirmNewPassword,
    );
  }

  changePassword() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final ChangePasswordResponse response = await LoginService.changePassword(
          tipoDocumento: state.tipoDocumento?.codigo,
          numeroDocumento: state.numeroDocumento,
          password: '',
          passwordNuevo: state.newPassword);
      if (response.success) {
        AppRouter.go('/recuperar-contra/contra-act');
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

class RecuperarContraState {
  final String numeroDocumento;
  final TipoDocumento? tipoDocumento;
  final List<TipoDocumento> tiposDocumentos;
  final bool check;
  final TipoDestino tipoDestino;
  final String newPassword;
  final String confirmNewPassword;
  final String mensajeVerificarCodigo;
  final bool codigoVerificado;

  RecuperarContraState({
    this.numeroDocumento = '',
    this.tipoDocumento,
    this.tiposDocumentos = const [],
    this.check = false,
    this.tipoDestino = TipoDestino.email,
    this.newPassword = '',
    this.confirmNewPassword = '',
    this.mensajeVerificarCodigo = '',
    this.codigoVerificado = false,
  });

  RecuperarContraState copyWith({
    String? numeroDocumento,
    ValueGetter<TipoDocumento?>? tipoDocumento,
    List<TipoDocumento>? tiposDocumentos,
    bool? check,
    TipoDestino? tipoDestino,
    String? newPassword,
    String? confirmNewPassword,
    String? mensajeVerificarCodigo,
    bool? codigoVerificado,
  }) =>
      RecuperarContraState(
          numeroDocumento: numeroDocumento ?? this.numeroDocumento,
          tipoDocumento:
              tipoDocumento != null ? tipoDocumento() : this.tipoDocumento,
          tiposDocumentos: tiposDocumentos ?? this.tiposDocumentos,
          tipoDestino: tipoDestino ?? this.tipoDestino,
          newPassword: newPassword ?? this.newPassword,
          confirmNewPassword: confirmNewPassword ?? this.confirmNewPassword,
          check: check ?? this.check,
          mensajeVerificarCodigo:
              mensajeVerificarCodigo ?? this.mensajeVerificarCodigo,
          codigoVerificado: codigoVerificado ?? this.codigoVerificado);
}
