import 'package:sab_bolsapp/api/api_cambipoint.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/mapper/cambipoint_mapper.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/models/cambipoint_estatus_operacion_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/models/cambipoint_lista_operaciones_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/models/cambipoint_registrar_operaciones_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/models/cambipoint_ver_detalle_operacion_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

final apiCambipoint = ApiCambipoint();

class CambipointOperacionesService {
  CambipointOperacionesService();

  static Future<RegistrarOperacionResponse> addOperacion({
    required String sabCode,
    required double exchangeRate,
    required String typeOperation,
    required String typeDepositCurrency,
    required double depositAmount,
    required String typeRewardCurrency,
    required double rewardAmount,
    required String userRegistration,
    required String environment,
    required String channel,
    required String portfolio,
    required String originBankAccountType,
    required String originBankCode,
    required String shortNameBankOrigin,
    required String fullNameBankOrigin,
    required String bankAccountNumberOrigin,
    required String paymentMethodCodeOrigin,
    required String destinationBankAccountType,
    required String destinationBankCode,
    required String shortNameBankDestination,
    required String fullNameBankDestination,
    required String bankAccountNumberDestination,
    required String paymentMethodCodeDestination,
  }) async {
    try {
      Map<String, dynamic> form = {
        "sabCode": sabCode,
        "exchangeRate": exchangeRate,
        "typeOperation": typeOperation,
        "typeDepositCurrency": typeDepositCurrency,
        "depositAmount": depositAmount,
        "typeRewardCurrency": typeRewardCurrency,
        "rewardAmount": rewardAmount,
        "userRegistration": userRegistration,
        "environment": environment,
        "channel": channel,
        "portfolio": portfolio,
        "originBankAccountType": originBankAccountType,
        "originBankCode": originBankCode,
        "shortNameBankOrigin": shortNameBankOrigin,
        "fullNameBankOrigin": fullNameBankOrigin,
        "bankAccountNumberOrigin": bankAccountNumberOrigin,
        "paymentMethodCodeOrigin": paymentMethodCodeOrigin,
        "destinationBankAccountType": destinationBankAccountType,
        "destinationBankCode": destinationBankCode,
        "shortNameBankDestination": shortNameBankDestination,
        "fullNameBankDestination": fullNameBankDestination,
        "bankAccountNumberDestination": bankAccountNumberDestination,
        "paymentMethodCodeDestination": paymentMethodCodeDestination,
      };

      final response =
          await apiCambipoint.post('/registerOperation', data: form);
      return RegistrarOperacionResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<ListaOperacionResponse> getOperaciones({
    required String sabCode,
    required String typeOperation,
    required String dateFrom,
    required String dateTo,
    required String status,
    required String situation,
  }) async {
    try {
      Map<String, dynamic> form = {
        "sabCode": sabCode,
        "typeOperation": typeOperation,
        "dateFrom": dateFrom,
        "dateTo": dateTo,
        "status": status,
        "situation": situation,
      };
      final response = await apiCambipoint.post('/listOperations', data: form);

      return ListaOperacionResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<VerDetalleOperacionResponse> detalleOperacion({
    required String sabCode,
    required String operacionId,
  }) async {
    try {
      Map<String, dynamic> form = {
        "sabCode": sabCode,
        "idOperacion": operacionId,
      };
      final response = await apiCambipoint.post('/operationDetail', data: form);

      return VerDetalleOperacionResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<List<Estado>> getEstatusOperacion() async {
    try {
      final response = await apiCambipoint.get('/operationStatus');

      final List<EstadoService> estados =
          EstatusOperacionResponse.fromJson(response.data).data;

      return CambipointMapper.mapEstatusCambipoint(estados);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error', e);
      throw ServiceException(errorMessage);
    }
  }
}
