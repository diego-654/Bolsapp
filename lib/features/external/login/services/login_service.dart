import 'dart:convert';
import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/external/login/models/detalle_usuario_juridico_response.dart';
import 'package:sab_bolsapp/features/external/login/models/detalle_usuario_natural_response.dart';
import 'package:sab_bolsapp/features/external/login/models/change_password_response.dart';
import 'package:sab_bolsapp/features/external/login/models/envio_codigo_dispositivo_response.dart';
import 'package:sab_bolsapp/features/external/login/models/envio_codigo_response.dart';
import 'package:sab_bolsapp/features/external/login/models/login_natural_response.dart';
import 'package:sab_bolsapp/features/external/login/models/tipo_documentos_response.dart';
import 'package:sab_bolsapp/features/external/login/models/verificar_codigo_dispositivo_response.dart';
import 'package:sab_bolsapp/features/external/login/models/verificar_codigo_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

class LoginService {
  setDetalleUsuarioNatural(
      {required DetalleUsuarioNatural detalleUsuarioNatural}) async {
    await StorageService.set<String>(
        'detalleUsuarioNatural', jsonEncode(detalleUsuarioNatural));
  }

  setDetalleUsuarioJuridico(
      {required DetalleUsuarioJuridico detalleUsuarioJuridico}) async {
    await StorageService.set<String>(
        'detalleUsuarioJuridico', jsonEncode(detalleUsuarioJuridico));
  }

  Future<DetalleUsuarioNatural?> getDetalleUsuarioNatural() async {
    final detalleUserParse =
        await StorageService.get<String>('detalleUsuarioNatural');
    if (detalleUserParse != null) {
      try {
        final user =
            DetalleUsuarioNatural.fromJson(jsonDecode(detalleUserParse));
        return user;
      } catch (e) {
        return null;
      }
    }

    return null;
  }

  Future<DetalleUsuarioJuridico?> getDetalleUsuarioJuridico() async {
    final detalleUserParse =
        await StorageService.get<String>('detalleUsuarioJuridico');
    if (detalleUserParse != null) {
      try {
        final user =
            DetalleUsuarioJuridico.fromJson(jsonDecode(detalleUserParse));
        return user;
      } catch (e) {
        return null;
      }
    }

    return null;
  }

  static Future<LoginResponse> loginSab(
      {required String tipoDocumento,
      required String numeroDocumento,
      required String password,
      required String dispositivo,
      required String ruc,
      String captcha = ''}) async {
    try {
      Map<String, dynamic> form = {
        "tipo_doc": tipoDocumento,
        "nro_doc": numeroDocumento,
        "password": password,
        "dispositivo": dispositivo,
        "ruc": ruc,
        "codigoCaptcha": captcha,
      };

      final response = await ApiWithToken()
          .post('/api/authentication/login', data: form, withToken: false);

      return LoginResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al iniciar sesión.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<TipoDocumentosResponse> obtenerDocumentosIdentidad() async {
    try {
      final response =
          await ApiWithToken().get('/maestro/tipo-documento', withToken: false);

      return TipoDocumentosResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al cargar los datos de identidad.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<EnvioCodigoResponse> enviarCodigo({
    required String? tipoDocumento,
    required String numeroDocumento,
    required String tipoEnvio,
  }) async {
    try {
      Map<String, dynamic> form = {
        "tipo_doc": tipoDocumento,
        "nro_doc": numeroDocumento,
        "tipo_envio": tipoEnvio,
      };

      final response = await ApiWithToken().post(
          '/api/authentication/enviar-codigo',
          data: form,
          withToken: false);

      return EnvioCodigoResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al enviar código.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<EnvioCodigoDispositivoResponse> enviarCodigoDispositivo({
    required String? tipoDocumento,
    required String numeroDocumento,
    required String tipoEnvio,
    required String dispositivo,
  }) async {
    try {
      Map<String, dynamic> form = {
        "tipo_doc": tipoDocumento,
        "nro_doc": numeroDocumento,
        "tipo_envio": tipoEnvio,
        "dispositivo": dispositivo,
      };

      final response = await ApiWithToken().post(
          '/api/authentication/enviar-codigo-validar',
          data: form,
          withToken: false);

      return EnvioCodigoDispositivoResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al enviar código.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<VerificarCodigoResponse> verificarCodigo({
    required String? tipoDocumento,
    required String numeroDocumento,
    required String codigoInternet,
  }) async {
    try {
      Map<String, dynamic> form = {
        "tipo_doc": tipoDocumento,
        "nro_doc": numeroDocumento,
        "codigo_internet": codigoInternet,
      };

      final response = await ApiWithToken().post(
          '/api/authentication/verificar-codigo',
          data: form,
          withToken: false);

      return VerificarCodigoResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al verificar codigo.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<VerificarCodigoDispositivoResponse> verificarCodigoDispositivo({
    required String? tipoDocumento,
    required String numeroDocumento,
    required String codigoInternet,
    required String dispositivo,
  }) async {
    try {
      Map<String, dynamic> form = {
        "tipo_doc": tipoDocumento,
        "nro_doc": numeroDocumento,
        "codigo_internet": codigoInternet,
        "dispositivo": dispositivo,
      };

      final response = await ApiWithToken().post(
          '/api/authentication/verificar-codigo-validar',
          data: form,
          withToken: false);

      return VerificarCodigoDispositivoResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al verificar codigo.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<DetalleUsuarioNaturalResponse> buscarDetalleUsuarioNatural({
    required String? tipoDocumento,
    required String numeroDocumento,
  }) async {
    try {
      Map<String, dynamic> form = {
        "tipo_doc": tipoDocumento,
        "nro_doc": numeroDocumento,
      };

      final response = await ApiWithToken().post(
        '/api/authentication/usuario',
        data: form,
      );

      return DetalleUsuarioNaturalResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error en el servicio.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<DetalleUsuarioJuridicoResponse> buscarDetalleUsuarioJuridico({
    required String? tipoDocumento,
    required String numeroDocumento,
    required String codigoCliente,
    required String tipoCuenta,
  }) async {
    try {
      Map<String, dynamic> form = {
        "tipo_doc": tipoDocumento,
        "nro_doc": numeroDocumento,
        "cod_cliente": codigoCliente,
        "tipo_cuenta": tipoCuenta,
      };

      final response = await ApiWithToken().post(
        '/api/authentication/detalle-usuario',
        data: form,
      );

      return DetalleUsuarioJuridicoResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error en el servicio.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<ChangePasswordResponse> changePassword({
    required String? tipoDocumento,
    required String numeroDocumento,
    required String password,
    required String passwordNuevo,
  }) async {
    try {
      Map<String, dynamic> form = {
        "tipo_doc": tipoDocumento,
        "nro_doc": numeroDocumento,
        "password": password,
        "password_nuevo": passwordNuevo,
      };

      final response = await ApiWithToken().post(
          '/api/authentication/change-password',
          data: form,
          withToken: false);

      return ChangePasswordResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al cambiar de contraseña.', e);
      throw ServiceException(errorMessage);
    }
  }
}
