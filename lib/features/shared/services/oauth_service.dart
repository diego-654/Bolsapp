import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/shared/models/oauth_token_storage.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

class OAuthService {
  static Future<(bool, String)> validateOauthToken() async {
    OAuthTokenStorage? oAuthToken = await getOauthToken();

    if (oAuthToken != null) {
      int expirationDate = oAuthToken.expirationDate;
      // Obtiene la marca de tiempo actual
      int currentTimestamp = DateTime.now().millisecondsSinceEpoch;

      //valida si la fecha de expiracion es mayor a la fecha actual
      if (expirationDate > currentTimestamp) {
        return (true, oAuthToken.accessToken);
      }
    }

    return (false, '');
  }

  static Future<OAuthTokenStorage?> getOauthToken() async {
    final Map<String, dynamic>? oAuthTokenStorage =
        await StorageService.get<Map<String, dynamic>>(
      StorageKeys.oAuthToken,
    );
    if (oAuthTokenStorage == null) return null;

    return OAuthTokenStorage.fromJson(oAuthTokenStorage);
  }

  static Future<void> setOauthToken(OAuthTokenStorage token) async {
    await StorageService.set<Map<String, dynamic>>(
      StorageKeys.oAuthToken,
      token.toJson(),
    );
  }
}
