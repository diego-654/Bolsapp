import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';

final cambiarCorreoProvider =
    StateNotifierProvider<CambiarCorreoNotifier, CambiarCorreoState>((ref) {
  return CambiarCorreoNotifier(ref);
});

class CambiarCorreoNotifier extends StateNotifier<CambiarCorreoState> {
  CambiarCorreoNotifier(this.ref) : super(CambiarCorreoState());
  final Ref ref;

  LoginService loginService = LoginService();

  initData() async {
    final detalleUser = await LoginService().getDetalleUsuarioNatural();
    state = state.copyWith(
      correo: detalleUser?.email,
      password: '',
    );
  }

  changePassword(String password) {
    state = state.copyWith(
      password: password,
    );
  }

  changeCorreo(String correo) {
    state = state.copyWith(
      correo: correo,
    );
  }
}

class CambiarCorreoState {
  final String correo;
  final String password;

  CambiarCorreoState({
    this.correo = '',
    this.password = '',
  });

  CambiarCorreoState copyWith({
    String? correo,
    String? password,
  }) =>
      CambiarCorreoState(
        correo: correo ?? this.correo,
        password: password ?? this.password,
      );
}
