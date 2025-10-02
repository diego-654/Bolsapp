import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class AuthService {
  Future<bool> verifyAuth() async {
    final tokenValido = await verifyToken();
    final UserStorage? userStorage = await getUserStorage();

    return tokenValido && userStorage != null;
  }

  verifyToken() async {
    final String? tokenSab = await StorageService.get<String>(
      StorageKeys.tokenSab,
    );

    if (tokenSab == null) return false;

    Map<String, dynamic> decodedToken = JwtDecoder.decode(tokenSab);

    // Obtiene la marca de tiempo de expiración del token
    int expirationTimestamp = decodedToken['exp'];

    // Obtiene la marca de tiempo actual
    int currentTimestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    //si el token es invalido
    if (currentTimestamp >= expirationTimestamp) {
      return false;
    }
    return true;
  }

  static removeStorage() async {
    await StorageService.remove(StorageKeys.userStorage);
    await StorageService.remove(StorageKeys.detalleUsuarioNatural);
    await StorageService.remove(StorageKeys.detalleUsuarioJuridico);
    await StorageService.remove(StorageKeys.portafolio);
    await StorageService.remove(StorageKeys.moneda);
    await StorageService.remove(StorageKeys.tokenSab);
    await StorageService.remove(StorageKeys.tokenCorebit);
    
  }

  static Future<UserStorage?> getUserStorage() async {
    try {
      final Map<String, dynamic>? userStorage =
          await StorageService.get<Map<String, dynamic>>(
        StorageKeys.userStorage,
      );
      if (userStorage == null) return null;

      return UserStorage.fromJson(userStorage);
    } catch (e) {
      return null;
    }
  }

  static Future<void> setUserStorage(UserStorage userStorage) async {
    await StorageService.set<Map<String, dynamic>>(
      StorageKeys.userStorage,
      userStorage.toJson(),
    );
  }

  static logout() async {
    await removeStorage();
    AppRouter.go('/');
  }
}
