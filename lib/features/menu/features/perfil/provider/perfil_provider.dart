import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/external/login/models/envio_codigo_response.dart';
import 'package:sab_bolsapp/features/external/login/models/login_natural_response.dart';
import 'package:sab_bolsapp/features/external/login/models/verificar_codigo_response.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/models/actualiza_dato_response.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/services/perfil_service.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/services/device_service.dart';

final perfilProvider =
    StateNotifierProvider<PerfilNotifier, PerfilState>((ref) {
  return PerfilNotifier(ref);
});

class PerfilNotifier extends StateNotifier<PerfilState> {
  PerfilNotifier(this.ref) : super(PerfilState());
  final Ref ref;

  LoginService loginService = LoginService();

  confirmarPassword({
    required String password,
    required String location,
  }) async {
    ref.read(loaderProvider.notifier).showLoader();
    final UserStorage? usuario = await AuthService.getUserStorage();

    final String? numeroDocumento = usuario?.numeroDocumento;
    final String? tipoDocumento = usuario?.tipoDocumento;
    final TipoUsuario? tipoUsuario = usuario?.tipoUsuario;
    final String? ruc = usuario?.ruc;

    final LoginResponse loginResponse;

    try {
      String deviceUuid = await DeviceService.uuid();

      if (tipoUsuario == TipoUsuario.persona) {
        loginResponse = await LoginService.loginSab(
            numeroDocumento: numeroDocumento ?? '',
            password: password,
            tipoDocumento: tipoDocumento ?? '',
            dispositivo: deviceUuid,
            ruc: '');
      } else {
        loginResponse = await LoginService.loginSab(
          numeroDocumento: numeroDocumento ?? '',
          password: password,
          tipoDocumento: tipoDocumento ?? '',
          ruc: ruc ?? '',
          dispositivo: deviceUuid,
        );
      }

      if (loginResponse.success) {
        AppRouter.push(location);
      } else {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Contraseña incorrecta', SnackbarType.info);
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  enviarCodigo({
    required String location,
    bool reenviar = false,
  }) async {
    ref.read(loaderProvider.notifier).showLoader();

    final UserStorage? usuario = await AuthService.getUserStorage();

    final String? numeroDocumento = usuario?.numeroDocumento;
    final String? tipoDocumento = usuario?.tipoDocumento;
    try {
      final EnvioCodigoResponse response = await LoginService.enviarCodigo(
          tipoDocumento: tipoDocumento,
          numeroDocumento: numeroDocumento ?? '',
          tipoEnvio:
              state.tipoDestino == TipoDestino.celular ? 'sms' : 'email');

      if (response.success) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Código enviado', SnackbarType.info);
        state = state.copyWith(mensajeVerificarCodigo: response.msg);
        if (!reenviar) {
          AppRouter.push(location);
        }
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  verificarCodigo({
    required String codigoInternet,
    required String tipoCambio,
    required String locationExito,
    required String textoCambio,
  }) async {
    ref.read(loaderProvider.notifier).showLoader();

    final UserStorage? usuario = await AuthService.getUserStorage();

    final String? numeroDocumento = usuario?.numeroDocumento;
    final String? tipoDocumento = usuario?.tipoDocumento;

    try {
      final VerificarCodigoResponse response =
          await LoginService.verificarCodigo(
              tipoDocumento: tipoDocumento,
              numeroDocumento: numeroDocumento ?? '',
              codigoInternet: codigoInternet);

      if (response.success) {
        await actualizarDato(
          tipoCambio: tipoCambio,
          location: locationExito,
          textoCambio: textoCambio,
        );
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  actualizarDato({
    required String tipoCambio,
    required String location,
    required String textoCambio,
  }) async {
    final UserStorage? usuario = await AuthService.getUserStorage();

    final String? numeroDocumento = usuario?.numeroDocumento;
    final String? tipoDocumento = usuario?.tipoDocumento;
    final ActualizarDatoResponse response;

    try {
      if (tipoCambio == 'celular') {
        response = await PerfilService.actualizarDato(
          tipoDocumento: tipoDocumento ?? '',
          numeroDocumento: numeroDocumento ?? '',
          celular: textoCambio,
        );
      } else {
        response = await PerfilService.actualizarDato(
          tipoDocumento: tipoDocumento ?? '',
          numeroDocumento: numeroDocumento ?? '',
          correo: textoCambio,
        );
      }

      if (response.success) {
        AppRouter.push(location);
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

  changeTipoDestino(TipoDestino tipoDestino) {
    state = state.copyWith(tipoDestino: tipoDestino);
  }
}

class PerfilState {
  final TipoDestino tipoDestino;
  final String? fullName;
  final String mensajeVerificarCodigo;

  PerfilState(
      {this.tipoDestino = TipoDestino.celular,
      this.fullName,
      this.mensajeVerificarCodigo = ''});

  PerfilState copyWith({
    TipoDestino? tipoDestino,
    String? fullName,
    String? mensajeVerificarCodigo,
  }) =>
      PerfilState(
        tipoDestino: tipoDestino ?? this.tipoDestino,
        fullName: fullName ?? this.fullName,
        mensajeVerificarCodigo:
            mensajeVerificarCodigo ?? this.mensajeVerificarCodigo,
      );
}
