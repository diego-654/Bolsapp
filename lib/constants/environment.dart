import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static initEnvironment() async {
    await dotenv.load();
  }

  static String urlBase = dotenv.get('URL_BASE');
  static String urlBaseOauth = dotenv.get('URL_BASE_OAUTH');
  static String urlEECC = dotenv.get('URL_EECC');
  static String urlCorebit = dotenv.get('URL_COREBIT');
  static String urlDMA = dotenv.get('URL_DMA');
  static String urlTarifario = dotenv.get('URL_TARIFARIO');
  static String urlBaseWithToken = dotenv.get('URL_BASE_WITH_TOKEN');
  static String urlCambipoint = dotenv.get('URL_CAMBIPOINT');
  static String urlSocket = dotenv.get('URL_SOCKET');
  static String userAuthorization = dotenv.get('USER_AUTHORIZATION');
  static String userRegistration = dotenv.get('USER_REGISTRATION');
}
