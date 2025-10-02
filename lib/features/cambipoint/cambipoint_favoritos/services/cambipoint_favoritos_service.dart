import 'package:sab_bolsapp/api/api_cambipoint.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/models/cambipoint_lista_favoritos_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/models/cambipoint_toggle_favorito_model.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

final apiCambipoint = ApiCambipoint();

class CambipointFavoritosService {
  CambipointFavoritosService();
  static Future<ListaFavoritosResponse> getFavoritos({
    required String sabCode,
    required String transaction,
    required String bankCode,
  }) async {
    try {
      Map<String, dynamic> form = {
        "sabCode": sabCode,
        "transaction": transaction,
        "bankCode": bankCode,
      };

      final response = await apiCambipoint.post('/findFavorite', data: form);

      return ListaFavoritosResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<ToggleFavoriteResponse> toggleFavorito({
    required String operationNumber,
    required String sabCode,
    required String transaction,
    required double exchangeRate,
    required String originCurrencyCode,
    required String currencyOrigin,
    required double amountOrigin,
    required String destinationCurrencyCode,
    required String currencyDestination,
    required double amountDestination,
    required String originAccountType,
    required int originBankCode,
    required String originBankNameShort,
    required String originBankNameFull,
    required String originBankAccountNumber,
    required String destinationAccountType,
    required int destinationBankCode,
    required String destinationBankNameShort,
    required String destinationBankNameFull,
    required String destinationBankAccountNumber,
  }) async {
    try {
      Map<String, dynamic> form = {
        "operationNumber": operationNumber,
        "sabCode": sabCode,
        "transaction": transaction,
        "exchangeRate": exchangeRate,
        "originCurrencyCode": originCurrencyCode,
        "currencyOrigin": currencyOrigin,
        "amountOrigin": amountOrigin,
        "destinationCurrencyCode": destinationCurrencyCode,
        "currencyDestination": currencyDestination,
        "amountDestination": amountDestination,
        "originAccountType": originAccountType,
        "originBankCode": originBankCode,
        "originBankNameShort": originBankNameShort,
        "originBankNameFull": originBankNameFull,
        "originBankAccountNumber": originBankAccountNumber,
        "destinationAccountType": destinationAccountType,
        "destinationBankCode": destinationBankCode,
        "destinationBankNameShort": destinationBankNameShort,
        "destinationBankNameFull": destinationBankNameFull,
        "destinationBankAccountNumber": destinationBankAccountNumber,
      };

      final response = await apiCambipoint.post('/toggleFavorite', data: form);

      return ToggleFavoriteResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }
}
