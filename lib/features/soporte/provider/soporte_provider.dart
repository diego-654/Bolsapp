import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/soporte/model/soporte_response.dart';
import 'package:sab_bolsapp/features/soporte/services/soporte_service.dart';
import 'package:url_launcher/url_launcher.dart';

final soporteProvider =
    StateNotifierProvider<SoporteNotifier, SoporteState>((ref) {
  return SoporteNotifier(ref);
});

class SoporteNotifier extends StateNotifier<SoporteState> {
  SoporteNotifier(this.ref) : super(SoporteState());
  final Ref ref;

  LoginService loginService = LoginService();

  initData() {
    state = state.copyWith(mensajeEnviado: false, texto: '', mensajeExito: '');
  }

  sendEmailToSoporte({String? texto, bool showSnackbar = false}) async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final UserStorage? usuario = await AuthService.getUserStorage();

      final String? tipoDocumento = usuario?.tipoDocumento;
      final String? numeroDocumento = usuario?.numeroDocumento;

      final SoporteResponse response = await SoporteService.sendEmail(
        tipoDocumento: tipoDocumento ?? '',
        numeroDocumento: numeroDocumento ?? '',
        texto: texto ?? state.texto,
      );

      if (response.success) {
        state =
            state.copyWith(mensajeEnviado: true, mensajeExito: response.msg);
        if (showSnackbar) {
          ref.read(snackbarProvider.notifier).showSnackbar(
              'Mensaje enviado con éxito a su Representante',
              SnackbarType.info);
        }
      } else {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Error', SnackbarType.info);
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  soporteCelular() async {
    try {
      final UserStorage? usuario = await AuthService.getUserStorage();

      final String? tipoDocumento = usuario?.tipoDocumento;
      final String? numeroDocumento = usuario?.numeroDocumento;

      final SoporteResponse response = await SoporteService.soporteCelular(
        tipoDocumento: tipoDocumento ?? '',
        numeroDocumento: numeroDocumento ?? '',
      );

      if (response.success) {
        launchWhatsapp(response.celular!);
      } else {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Error', SnackbarType.info);
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  launchWhatsapp(String contact) async {
    String text =
        'Hola buen día! Requiero apoyo en el aplicativo de Grupo Coril SAB';
    String androidUrl = "whatsapp://send?phone=$contact&text=$text";
    String iosUrl = "https://wa.me/$contact?text=${Uri.parse(text)}";

    String webUrl = 'https://api.whatsapp.com/send/?phone=$contact&text=hi';

    try {
      if (Platform.isIOS) {
        if (await canLaunchUrl(Uri.parse(iosUrl))) {
          await launchUrl(Uri.parse(iosUrl));
        }
      } else {
        await launchUrl(Uri.parse(androidUrl));
      }
    } catch (e) {
      await launchUrl(Uri.parse(webUrl), mode: LaunchMode.externalApplication);
    }
  }

  changeTexto(String texto) {
    state = state.copyWith(texto: texto);
  }
}

class SoporteState {
  final bool mensajeEnviado;
  final String texto;
  final String mensajeExito;
  final String celularSoporte;

  SoporteState(
      {this.mensajeEnviado = false,
      this.texto = '',
      this.mensajeExito = '',
      this.celularSoporte = ''});

  SoporteState copyWith(
          {bool? mensajeEnviado,
          String? texto,
          String? mensajeExito,
          String? celularSoporte}) =>
      SoporteState(
        mensajeEnviado: mensajeEnviado ?? this.mensajeEnviado,
        texto: texto ?? this.texto,
        mensajeExito: mensajeExito ?? this.mensajeExito,
        celularSoporte: celularSoporte ?? this.celularSoporte,
      );
}
