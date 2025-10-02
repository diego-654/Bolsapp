import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/external/login/models/change_password_response.dart';
import 'package:sab_bolsapp/features/external/login/models/envio_codigo_response.dart';
import 'package:sab_bolsapp/features/external/login/models/tipo_documentos_response.dart';
import 'package:sab_bolsapp/features/external/login/models/verificar_codigo_response.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

final cambiarContraProvider =
    StateNotifierProvider<CambiarContraNotifier, CambiarContraState>((ref) {
  return CambiarContraNotifier(ref);
});

class CambiarContraNotifier extends StateNotifier<CambiarContraState> {
  CambiarContraNotifier(this.ref) : super(CambiarContraState());
  final Ref ref;

  LoginService loginService = LoginService();

  initData() {
    state = state.copyWith(
      numeroDocumento: '',
      tipoDocumento: () => null,
      newPassword: '',
      oldPassword: '',
      confirmNewPassword: '',
    );
  }

  changeTipoDocumento(TipoDocumento tipoDocumento) {
    state = state.copyWith(
      tipoDocumento: () => tipoDocumento,
    );
  }

  changeTipoDestino(TipoDestino tipoDestino) {
    state = state.copyWith(
      tipoDestino: tipoDestino,
    );
  }

  enviarCodigo({bool reenviar = false}) async {
    ref.read(loaderProvider.notifier).showLoader();
    final UserStorage? usuario = await AuthService.getUserStorage();

    String? numeroDocumento = usuario?.numeroDocumento;
    String? tipoDocumento = usuario?.tipoDocumento;

    try {
      final EnvioCodigoResponse response = await LoginService.enviarCodigo(
        tipoDocumento: tipoDocumento,
        numeroDocumento: numeroDocumento ?? '',
        tipoEnvio: state.tipoDestino == TipoDestino.celular ? 'sms' : 'email',
      );
      if (response.success) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Código enviado', SnackbarType.info);
        state = state.copyWith(mensajeVerificarCodigo: response.msg);
        if (!reenviar) {
          AppRouter.push('/perfil/cambiar-contra/codigo');
        }
      } else {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar(response.msg, SnackbarType.info);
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

    final UserStorage? usuario = await AuthService.getUserStorage();

    String? numeroDocumento = usuario?.numeroDocumento;
    String? tipoDocumento = usuario?.tipoDocumento;

    try {
      final VerificarCodigoResponse response =
          await LoginService.verificarCodigo(
        tipoDocumento: tipoDocumento,
        numeroDocumento: numeroDocumento ?? '',
        codigoInternet: codigoInternet,
      );

      if (response.success) {
        await changePassword(
          numeroDocumento: numeroDocumento,
          tipoDocumento: tipoDocumento,
        );
      } else {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar(response.msg, SnackbarType.info);
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  changeNewPassword(String newPassword) {
    state = state.copyWith(
      newPassword: newPassword,
    );
  }

  changeOldPassword(String oldPassword) {
    state = state.copyWith(
      oldPassword: oldPassword,
    );
  }

  changeConfirmNewPassword(String confirmNewPassword) {
    state = state.copyWith(
      confirmNewPassword: confirmNewPassword,
    );
  }

  changePassword({required numeroDocumento, required tipoDocumento}) async {
    try {
      final ChangePasswordResponse response = await LoginService.changePassword(
        tipoDocumento: tipoDocumento,
        numeroDocumento: numeroDocumento,
        password: state.oldPassword,
        passwordNuevo: state.newPassword,
      );
      if (response.success) {
        AppRouter.push('/perfil/cambiar-contra/exito');
      } else {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar(response.msg, SnackbarType.info);
        AppRouter.go('/perfil/cambiar-contra');
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }

  bool validarContrasena(String contrasena) {
    // Expresión regular para verificar los requisitos de la contraseña
    RegExp regex = RegExp(r'^(?=.*?[A-Z])(?=.*?[0-9]).{8,}$');

    // Verificar si la contraseña coincide con la expresión regular
    // return regex.hasMatch(contrasena);
    return regex.hasMatch(contrasena);
  }

  verifyForm() async {
    if (!validarContrasena(state.newPassword)) {
      ref.read(snackbarProvider.notifier).showSnackbar(
          'La contraseña debe contener un mínimo de 8 caracteres, una mayúscula y un número',
          SnackbarType.info);
    } else {
      // TODO: confirmar si se debe confirmar la contra actual en la primera screen
      AppRouter.push('/perfil/cambiar-contra/destino');
    }
  }
}

class CambiarContraState {
  final String numeroDocumento;
  final TipoDocumento? tipoDocumento;
  final List<TipoDocumento> tiposDocumentos;
  final bool check;
  final TipoDestino tipoDestino;
  final String newPassword;
  final String confirmNewPassword;
  final String oldPassword;
  final String mensajeVerificarCodigo;

  CambiarContraState({
    this.numeroDocumento = '',
    this.tipoDocumento,
    this.tiposDocumentos = const [],
    this.check = false,
    this.tipoDestino = TipoDestino.email,
    this.newPassword = '',
    this.confirmNewPassword = '',
    this.oldPassword = '',
    this.mensajeVerificarCodigo = '',
  });

  CambiarContraState copyWith({
    String? numeroDocumento,
    ValueGetter<TipoDocumento?>? tipoDocumento,
    List<TipoDocumento>? tiposDocumentos,
    bool? check,
    TipoDestino? tipoDestino,
    String? newPassword,
    String? confirmNewPassword,
    String? oldPassword,
    String? mensajeVerificarCodigo,
  }) =>
      CambiarContraState(
        numeroDocumento: numeroDocumento ?? this.numeroDocumento,
        tipoDocumento:
            tipoDocumento != null ? tipoDocumento() : this.tipoDocumento,
        tiposDocumentos: tiposDocumentos ?? this.tiposDocumentos,
        tipoDestino: tipoDestino ?? this.tipoDestino,
        newPassword: newPassword ?? this.newPassword,
        confirmNewPassword: confirmNewPassword ?? this.confirmNewPassword,
        oldPassword: oldPassword ?? this.oldPassword,
        check: check ?? this.check,
        mensajeVerificarCodigo:
            mensajeVerificarCodigo ?? this.mensajeVerificarCodigo,
      );
}
