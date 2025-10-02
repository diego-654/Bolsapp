import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';

final cambiarCelularProvider =
    StateNotifierProvider<CambiarCelularNotifier, CambiarCelularState>((ref) {
  return CambiarCelularNotifier(ref);
});

class CambiarCelularNotifier extends StateNotifier<CambiarCelularState> {
  CambiarCelularNotifier(this.ref) : super(CambiarCelularState());
  final Ref ref;

  LoginService loginService = LoginService();

  initData() async {
    final detalleUser = await LoginService().getDetalleUsuarioNatural();
    state = state.copyWith(
      numeroTelefono: detalleUser?.telefono,
      password: '',
    );
  }

  changePassword(String password) {
    state = state.copyWith(
      password: password,
    );
  }

  changeNumeroTelefono(String numeroTelefono) {
    state = state.copyWith(
      numeroTelefono: numeroTelefono,
    );
  }
}

class CambiarCelularState {
  final String numeroTelefono;
  final String password;

  CambiarCelularState({
    this.numeroTelefono = '',
    this.password = '',
  });

  CambiarCelularState copyWith({
    String? numeroTelefono,
    String? password,
  }) =>
      CambiarCelularState(
        numeroTelefono: numeroTelefono ?? this.numeroTelefono,
        password: password ?? this.password,
      );
}
