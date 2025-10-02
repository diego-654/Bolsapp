import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/dashboard/services/dashboard_service.dart';
import 'package:sab_bolsapp/features/external/login/models/detalle_usuario_natural_response.dart';
import 'package:sab_bolsapp/features/external/login/models/envio_codigo_dispositivo_response.dart';
import 'package:sab_bolsapp/features/external/login/models/login_natural_response.dart';
import 'package:sab_bolsapp/features/external/login/models/tipo_documentos_response.dart';
import 'package:sab_bolsapp/features/external/login/models/verificar_codigo_dispositivo_response.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/services/device_service.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

final loginProvider = StateNotifierProvider<LoginNotifier, LoginState>((ref) {
  return LoginNotifier(ref);
});

class LoginNotifier extends StateNotifier<LoginState> {
  LoginNotifier(this.ref) : super(LoginState());
  final Ref ref;
  final DashboardService dashboardService = DashboardService();

  initData() async {
    // state = state.copyWith(
    //   numeroDocumento: '07905259',
    //   password: 'PRUEBA',
    //   ruc: '',
    //   tipoUsuario: TipoUsuario.persona,
    //   tipoDocumento: () => null,
    //   tiposDocumentos: [],
    // );

    state = state.copyWith(
      numeroDocumento: '',
      password: '',
      ruc: '',
      tipoUsuario: TipoUsuario.persona,
      tipoDocumento: () => null,
      tiposDocumentos: [],
      aceptoTerminos: false,
      mensajeVerificarCodigo: '',
      errorLineasProfundidadOcurrido: false,
      errorSaldoOcurrido: false,
      errorCarteraOcurrido: false,
    );

    await AuthService.removeStorage();
    await listarDocumentosIdentidad();
  }

  login({bool loader = true, String captcha = ''}) async {
    if (loader) {
      ref.read(loaderProvider.notifier).showLoader();
    }

    try {
      String deviceUuid = await DeviceService.uuid();

      LoginResponse loginResponse;

      loginResponse = await LoginService.loginSab(
          numeroDocumento: state.numeroDocumento,
          password: state.password,
          tipoDocumento: state.tipoDocumento?.codigo ?? '',
          dispositivo: kIsWeb ? 'WEB' : deviceUuid,
          ruc: state.tipoUsuario == TipoUsuario.persona ? '' : state.ruc,
          captcha: captcha);

      if (loginResponse.coderror == 0) {
        await AuthService.setUserStorage(UserStorage(
          tipoDocumento: loginResponse.data?.tipoDocumento ?? '',
          tipoCuenta: loginResponse.data?.tipoCuenta ?? '',
          tipoDocumentoCuenta: loginResponse.data?.tipoDocumentoCuenta ?? '',
          numeroDocumentoCuenta: loginResponse.data?.nroDocumentoCuenta ?? '',
          ruc: loginResponse.data?.nroDocumentoCuenta ?? '',
          tipoUsuario: state.tipoUsuario,
          numeroDocumento: state.numeroDocumento,
        ));

        await StorageService.set<String>(
          StorageKeys.tokenSab,
          loginResponse.token!,
        );

        await buscarDetalleUsuarioNatural();

        AppRouter.go('/portafolios');
      } else if (loginResponse.coderror == 2 || loginResponse.coderror == 3) {
        AppRouter.push('/login/destino');
      } else if (loginResponse.coderror == 1) {
        ref.read(snackbarProvider.notifier).showSnackbar(
            'Su contraseña o usuario son incorrectos, vuelva a intentarlo.',
            SnackbarType.info);
      } else {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Error.', SnackbarType.info);
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    if (loader) {
      ref.read(loaderProvider.notifier).dismissLoader();
    }
  }

  changeNumeroDocumento(String numeroDocumento) {
    state = state.copyWith(
      numeroDocumento: numeroDocumento,
    );
  }

  changeRuc(String ruc) {
    state = state.copyWith(
      ruc: ruc,
    );
  }

  changePassword(String password) {
    state = state.copyWith(
      password: password,
    );
  }

  changeTipoUsuario(TipoUsuario tipoUsuario) {
    state = state.copyWith(
      tipoUsuario: tipoUsuario,
    );
  }

  changeTipoDestino(TipoDestino tipoDestino) async {
    state = state.copyWith(
      tipoDestino: tipoDestino,
    );
    await enviarCodigoDispositivo();
  }

  changeTipoDocumento(TipoDocumento tipoDocumento) {
    state = state.copyWith(
      tipoDocumento: () => tipoDocumento,
    );
  }

  changeAceptoTerminos(bool aceptoTerminos) {
    state = state.copyWith(
      aceptoTerminos: aceptoTerminos,
    );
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

  enviarCodigoDispositivo({bool reenviar = false}) async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      String deviceUuid = await DeviceService.uuid();

      final EnvioCodigoDispositivoResponse response =
          await LoginService.enviarCodigoDispositivo(
        tipoDocumento: state.tipoDocumento?.codigo,
        numeroDocumento: state.numeroDocumento,
        tipoEnvio: state.tipoDestino == TipoDestino.celular ? 'sms' : 'email',
        dispositivo: deviceUuid,
      );

      if (response.success) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Código enviado', SnackbarType.info);
        state = state.copyWith(mensajeVerificarCodigo: response.msg);
        if (!reenviar) {
          AppRouter.push('/login/codigo');
        }
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  verificarCodigoDispositivo(String codigoInternet) async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      String deviceUuid = await DeviceService.uuid();

      final VerificarCodigoDispositivoResponse response =
          await LoginService.verificarCodigoDispositivo(
        tipoDocumento: state.tipoDocumento?.codigo,
        numeroDocumento: state.numeroDocumento,
        codigoInternet: codigoInternet,
        dispositivo: deviceUuid,
      );

      if (response.success) {
        await login(
          loader: false,
        );
      } else {
        ref.read(snackbarProvider.notifier).showSnackbar(
            'Ocurrió un error al verificar codigo.', SnackbarType.info);
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  buscarDetalleUsuarioNatural() async {
    try {
      final DetalleUsuarioNaturalResponse response =
          await LoginService.buscarDetalleUsuarioNatural(
        tipoDocumento: state.tipoDocumento?.codigo,
        numeroDocumento: state.numeroDocumento,
      );

      if (response.success) {
        await LoginService().setDetalleUsuarioNatural(
          detalleUsuarioNatural: response.data,
        );
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }

  changeErrorLineasProfundidadOcurrido() {
    state = state.copyWith(
      errorLineasProfundidadOcurrido: true,
    );
  }

  changeErrorSaldoOcurrido() {
    state = state.copyWith(
      errorSaldoOcurrido: true,
    );
  }

  changeErrorCarteraOcurrido() {
    state = state.copyWith(
      errorCarteraOcurrido: true,
    );
  }
}

enum TipoDestino { celular, email }

class LoginState {
  final String numeroDocumento;
  final String password;
  final String ruc;
  final TipoUsuario tipoUsuario;
  final TipoDestino? tipoDestino;
  final TipoDocumento? tipoDocumento;
  final List<TipoDocumento> tiposDocumentos;
  final bool aceptoTerminos;
  final String mensajeVerificarCodigo;
  final bool errorLineasProfundidadOcurrido;
  final bool errorSaldoOcurrido;
  final bool errorCarteraOcurrido;

  LoginState({
    this.numeroDocumento = '',
    this.tipoDocumento,
    this.tiposDocumentos = const [],
    this.password = '',
    this.ruc = '',
    this.tipoUsuario = TipoUsuario.persona,
    this.tipoDestino,
    this.aceptoTerminos = false,
    this.mensajeVerificarCodigo = '',
    this.errorLineasProfundidadOcurrido = false,
    this.errorSaldoOcurrido = false,
    this.errorCarteraOcurrido = false,
  });

  bool get botonInactivo =>
      !aceptoTerminos || numeroDocumento.isEmpty || password.isEmpty;

  LoginState copyWith({
    String? numeroDocumento,
    String? password,
    String? ruc,
    ValueGetter<TipoDocumento?>? tipoDocumento,
    List<TipoDocumento>? tiposDocumentos,
    TipoUsuario? tipoUsuario,
    TipoDestino? tipoDestino,
    bool? aceptoTerminos,
    String? mensajeVerificarCodigo,
    bool? errorLineasProfundidadOcurrido,
    bool? errorSaldoOcurrido,
    bool? errorCarteraOcurrido,
  }) =>
      LoginState(
        numeroDocumento: numeroDocumento ?? this.numeroDocumento,
        password: password ?? this.password,
        ruc: ruc ?? this.ruc,
        tipoDocumento:
            tipoDocumento != null ? tipoDocumento() : this.tipoDocumento,
        tiposDocumentos: tiposDocumentos ?? this.tiposDocumentos,
        tipoUsuario: tipoUsuario ?? this.tipoUsuario,
        tipoDestino: tipoDestino ?? this.tipoDestino,
        aceptoTerminos: aceptoTerminos ?? this.aceptoTerminos,
        mensajeVerificarCodigo:
            mensajeVerificarCodigo ?? this.mensajeVerificarCodigo,
        errorLineasProfundidadOcurrido: errorLineasProfundidadOcurrido ??
            this.errorLineasProfundidadOcurrido,
        errorSaldoOcurrido: errorSaldoOcurrido ?? this.errorSaldoOcurrido,
        errorCarteraOcurrido: errorCarteraOcurrido ?? this.errorCarteraOcurrido,
      );
}
