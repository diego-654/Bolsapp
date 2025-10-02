import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/buscar_pass_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/services/bolsapp_inicio_service.dart';
import 'package:sab_bolsapp/features/external/login/models/detalle_usuario_juridico_response.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/model/verify_access_response.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:url_launcher/url_launcher.dart';

final portafolioProvider =
    StateNotifierProvider<PortafolioNotifier, PortafolioState>((ref) {
  return PortafolioNotifier(ref);
});

class PortafolioNotifier extends StateNotifier<PortafolioState> {
  PortafolioNotifier(this.ref) : super(PortafolioState());
  final Ref ref;
  final LoginService loginService = LoginService();

  initData() {
    state = state.copyWith(
      portafolios: [],
    );
  }

  portafolioNatural() async {
    final UserStorage? usuario = await AuthService.getUserStorage();

    final String? numeroDocumento = usuario?.numeroDocumento;
    final String? tipoDocumento = usuario?.tipoDocumento;
    final PortafoliosResponse response =
        await PortafoliosService.portafolioService(
            tipoDocumento: tipoDocumento ?? '',
            numeroDocumento: numeroDocumento ?? '',
            ruc: '');
    if (response.success) {
      state = state.copyWith(
        portafolios: response.data,
      );
    }
  }

  portafolioJuridico() async {
    final UserStorage? usuario = await AuthService.getUserStorage();

    final String? numeroDocumento = usuario?.numeroDocumento;
    final String? tipoDocumento = usuario?.tipoDocumento;
    final String? ruc = usuario?.ruc;

    final PortafoliosResponse response =
        await PortafoliosService.portafolioService(
      tipoDocumento: tipoDocumento ?? '',
      numeroDocumento: numeroDocumento ?? '',
      ruc: ruc ?? '',
    );
    if (response.success) {
      state = state.copyWith(
        portafolios: response.data,
      );
    }
  }

  getPortafolios() async {
    ref.read(loaderProvider.notifier).showLoader();
    state = state.copyWith(portafolios: []);

    final UserStorage? usuario = await AuthService.getUserStorage();
    if (usuario == null) return;

    final tipoUsuario = usuario.tipoUsuario;

    try {
      if (tipoUsuario == TipoUsuario.persona) {
        await portafolioNatural();
      } else {
        await portafolioJuridico();
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  changePortafolio(Portafolio portafolio) {
    state = state.copyWith(
      portafolio: () => portafolio,
    );
  }

  //solo usar una vez en el main al iniciar la aplicacion, procurar acceder al portafolio mediante el provider.
  initPortafolio() async {
    final portafolio = await PortafoliosService().getPortafolio();
    state = state.copyWith(
      portafolio: () => portafolio,
    );
  }

  buscarDetalleUsuarioJuridico() async {
    final UserStorage? usuario = await AuthService.getUserStorage();
    final tipoUsuario = usuario?.tipoUsuario;
    if (tipoUsuario == TipoUsuario.persona) {
      return;
    }

    try {
      final DetalleUsuarioJuridicoResponse response =
          await LoginService.buscarDetalleUsuarioJuridico(
        tipoDocumento: usuario?.tipoDocumentoCuenta ?? '',
        numeroDocumento: usuario?.numeroDocumentoCuenta ?? '',
        codigoCliente: state.portafolio?.codigoSab.toString() ?? '',
        tipoCuenta: usuario?.tipoCuenta ?? '',
      );

      if (response.success) {
        await LoginService().setDetalleUsuarioJuridico(
          detalleUsuarioJuridico: response.data,
        );
      } else {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Problema en el servicio', SnackbarType.info);
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }

  Future<void> verifyAccessBolsapp() async {
    state = state.copyWith(bolsappHabilitado: false);
    ref.read(loaderProvider.notifier).showLoader();

    Portafolio? portafolio = await PortafoliosService().getPortafolio();

    final UserStorage? usuario = await AuthService.getUserStorage();
    final String? numeroDocumento = usuario?.numeroDocumento;

    try {
      final VerifyAccessResponse response =
          await PortafoliosService.verifyAccess(
              vista: "BOLSAPP",
              numeroDocumento: numeroDocumento ?? '',
              codigoCliente: portafolio?.codigoSab.toString() ?? '');

      if (response.success) {
        state = state.copyWith(
            bolsappHabilitado: response.data.codigo == "0" ? false : true);
      } else {
        state = state.copyWith(bolsappHabilitado: false);
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  void redirectBolsapp() async {
    ref.read(loaderProvider.notifier).showLoader();
    try {
      final UserStorage? usuario = await AuthService.getUserStorage();
      final Portafolio? portafolio = await PortafoliosService().getPortafolio();
      final BuscarPassResponse response = await BolsappInicioService.buscarPass(
          numeroDocumento: usuario?.numeroDocumento ?? ''
          ,codigoCliente: portafolio?.codigoSab.toString() ?? ''
          );
      final Uri url = Uri.parse(
         // 'http://bolsapp.grupocoril.com/account/signin-redirect/${usuario?.numeroDocumento}/${response.pass}/${portafolio?.codigoSab}');
          'http://bolsapp.grupocoril.com/');
      await launchUrl(url, webOnlyWindowName: '_blank');
    } catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    } finally {
      ref.read(loaderProvider.notifier).dismissLoader();
    }
  }
}

class PortafolioState {
  final List<Portafolio> portafolios;
  final Portafolio? portafolio;
  final bool bolsappHabilitado;

  PortafolioState({
    this.portafolios = const [],
    this.portafolio,
    this.bolsappHabilitado = true,
  });

  PortafolioState copyWith(
          {List<Portafolio>? portafolios,
          ValueGetter<Portafolio?>? portafolio,
          bool? bolsappHabilitado}) =>
      PortafolioState(
        portafolios: portafolios ?? this.portafolios,
        portafolio: portafolio != null ? portafolio() : this.portafolio,
        bolsappHabilitado: bolsappHabilitado ?? this.bolsappHabilitado,
      );
}
