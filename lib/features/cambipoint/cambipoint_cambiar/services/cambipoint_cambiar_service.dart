import 'package:sab_bolsapp/api/api_cambipoint.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_ahorro_promedio_response.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_cta_coril_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_horario_cambipoint_response.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_timer_response.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_tipo_moneda_response.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_validar_valor_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

final apiCambipoint = ApiCambipoint();

class CambipointCambiarService {
  CambipointCambiarService();

  static Future<TipoMonedaResponse> getTipoMoneda() async {
    try {
      final response = await apiCambipoint.get('/typeCurrency');
      return TipoMonedaResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<HorarioCambipointResponse> horarioCambipoint() async {
    try {
      final response = await apiCambipoint.get('/schedule');

      return HorarioCambipointResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<ValidarValorResponse> validarValores({
    required double amount,
    required String transaction,
    required String currency,
    required String destinationCurrency,
    required double destinationAmount,
    required double exchangeRate,
  }) async {
    try {
      Map<String, dynamic> form = {
        "amount": amount,
        "transaction": transaction,
        "currency": currency,
        "destinationCurrency": destinationCurrency,
        "destinationAmount": destinationAmount,
        "exchangeRate": exchangeRate,
      };

      final response = await apiCambipoint.post('/validateMinMax', data: form);
      return ValidarValorResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<AhorroPromedioResponse> getAhorroPromedio({
    required double amount,
    required String transaction,
  }) async {
    try {
      Map<String, dynamic> form = {
        "amount": amount,
        "transaction": transaction,
      };

      final response = await apiCambipoint.post('/validateSavings', data: form);
      return AhorroPromedioResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<TimerResponse> getData({
    required String transaction,
    required double fxRateBuy,
    required double fxRateSell,
    required double amount,
  }) async {
    try {
      Map<String, dynamic> form = {
        "transaction": transaction,
        "fxRateBuy": fxRateBuy,
        "fxRateSell": fxRateSell,
        "amount": amount,
      };

      final response = await apiCambipoint.post('/timer', data: form);

      return TimerResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<CuentasCorilResponse> getCuentasCoril({
    required String companyDocumentNumber,
    required String personalDocumentNumber,
    required String typeOfDocument,
    required String typeOfCurrency,
    required double amount,
  }) async {
    try {
      Map<String, dynamic> form = {
        "companyDocumentNumber": companyDocumentNumber,
        "personalDocumentNumber": personalDocumentNumber,
        "typeOfDocument": typeOfDocument,
        "typeOfCurrency": typeOfCurrency,
        "amount": amount,
      };

      final response =
          await apiCambipoint.post('/internalAccounts', data: form);

      return CuentasCorilResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }
}
