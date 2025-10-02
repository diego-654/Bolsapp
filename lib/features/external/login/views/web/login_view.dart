import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/constants/constans.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/external/login/widgets/input_numero_documento.dart';
import 'package:sab_bolsapp/features/external/login/widgets/input_password.dart';
import 'package:sab_bolsapp/features/external/login/widgets/input_ruc.dart';
import 'package:sab_bolsapp/features/external/login/widgets/selector_tipo_documento.dart';
import 'package:sab_bolsapp/features/external/login/widgets/selector_tipo_usuario.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_check.dart';
import 'package:sab_bolsapp/features/shared/html/android.dart'
    if (dart.library.html) 'package:sab_bolsapp/features/shared/html/web.dart'
    as html;
import 'package:url_launcher/url_launcher.dart';

class LoginWebView extends ConsumerStatefulWidget {
  const LoginWebView({super.key});

  @override
  LoginWebViewState createState() => LoginWebViewState();
}

class LoginWebViewState extends ConsumerState<LoginWebView> {
  String captcha = '';
  bool captchaOpen = false;
  dynamic subscription;
  ScrollController scrollController = ScrollController();
  String codigoTipoDocumento ='';

  @override
  void initState() {
    html.createIframe('assets/assets/html/recaptcha2.html', 'map_element1');
    setState(() {
      subscription = html.listen(
        (message) {
          if (message == 'captchaOpen') {
            setState(() {
              captchaOpen = true;
            });
            return;
          }

          if (message == 'captchaClose') {
            setState(() {
              captchaOpen = false;
            });
            return;
          }

          var data = jsonDecode(message ?? '');

          if (data['captchaCode'] != null) {
            setState(() {
              captcha = data['captchaCode'] ?? '';
            });
          }
        },
      );
    });

    super.initState();
  }

  @override
  void dispose() {
    html.cancel(subscription);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final screen = MediaQuery.of(context);

    return Scaffold(
      body: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 36,
                  ),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        isDarkMode
                            ? 'assets/images/log-web-dark.png'
                            : 'assets/images/log-web-light.png',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        constraints: const BoxConstraints(
                          maxWidth: 382,
                        ),
                        child: Column(
                          children: [
                            SvgPicture.asset(
                              isDarkMode
                                  ? 'assets/icons/grupo_coril_black.svg'
                                  : 'assets/icons/grupo_coril_logo.svg',
                              height: 77.847,
                              width: 260,
                            ),
                            const SizedBox(
                              height: 45,
                            ),
                            const SelectorTipoUsuario(),
                            const SizedBox(
                              height: 45,
                            ),
                            if (loginState.tipoUsuario == TipoUsuario.empresa)
                              InputRuc(
                                value: loginState.ruc,
                                onChanged: (value) {
                                  ref
                                      .read(loginProvider.notifier)
                                      .changeRuc(value);
                                },
                              ),
                            if (loginState.tipoUsuario == TipoUsuario.empresa)
                              const SizedBox(
                                height: 32,
                              ),
                            Row(
                              children: [
                                SelectorTipoDocumento(
                                  tipoDocumento: loginState.tipoDocumento,
                                  onChangedTipoDocumento: (tipoDocumento) {

                                    //setState(() {
                                      codigoTipoDocumento = tipoDocumento.codigo;
                                      // // print('codigoTipoDocumento: ${codigoTipoDocumento}');

                                   // });

                                    ref
                                        .read(loginProvider.notifier)
                                        .changeTipoDocumento(tipoDocumento);
                                  },
                                  tiposDocumentos: loginState.tiposDocumentos,
                                ),
                                const SizedBox(
                                  width: 14,
                                ),
                                Expanded(
                                  child: InputNumeroDocumento(
                                    check:
                                        loginState.numeroDocumento.length >= 8,
                                    numeroDocumento: loginState.numeroDocumento,
                                    onChangedNumeroDocumento: (value) {
                                      ref
                                          .read(loginProvider.notifier)
                                          .changeNumeroDocumento(value);
                                    },
                                    codigoTipoDocumento: codigoTipoDocumento,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 32,
                            ),
                            InputPassword(
                              value: loginState.password,
                              onChanged: (value) {
                                ref
                                    .read(loginProvider.notifier)
                                    .changePassword(value);
                              },
                            ),
                            const SizedBox(
                              height: 32 + 70 + 32,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomCheck(
                                  value: loginState.aceptoTerminos,
                                  onChanged: (bool value) {
                                    ref
                                        .read(loginProvider.notifier)
                                        .changeAceptoTerminos(value);
                                  },
                                ),
                                const SizedBox(
                                  width: 16,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Para continuar debe aceptar los',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                        height: 19.2 / 16,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                    const Text(
                                      'términos y condiciones.',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.ctaC300,
                                        height: 16 / 16,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                        decoration: TextDecoration.underline,
                                        decorationColor: AppColors.ctaC300,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 46,
                            ),
                            ButtonSession(
                              inactivo:
                                  loginState.botonInactivo || captcha == '',
                              textButton: 'Iniciar sesión',
                              functionButton: () {
                                ref
                                    .read(loginProvider.notifier)
                                    .login(captcha: captcha);
                              },
                            ),
                            const SizedBox(
                              height: 14,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '¿Olvidaste tu contraseña?',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.primario300,
                                    height: 14.4 / 12,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                                MouseRegion(
                                  cursor: SystemMouseCursors.click,
                                  child: GestureDetector(
                                    onTap: () {
                                      AppRouter.go('/recuperar-contra/buscar');
                                    },
                                    child: Text(
                                      ' Recupérala aquí',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: isDarkMode
                                            ? AppColors.secundariosSec03
                                            : AppColors.ctaC300,
                                        height: 1,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 46,
                            ),
                            MouseRegion(
                              cursor: SystemMouseCursors.click,
                              child: GestureDetector(
                                onTap: () {
                                  final Uri url = Uri.parse(
                                      'https://onboarding.grupocoril.com/crear-cuenta/');

                                  launchUrl(url);
                                },
                                child: const Text(
                                  'Soy nuevo, crear cuenta',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.ctaC300,
                                    height: 1,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                    decoration: TextDecoration.underline,
                                    decorationColor: AppColors.ctaC300,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: captchaOpen ? 180 : 120,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: captchaOpen
                      ? scrollController.offset
                      : loginState.tipoUsuario == TipoUsuario.persona
                          ? 427
                          : 517,
                  left: captchaOpen ? 0 : (screen.size.width - 304) / 2,
                  child: SizedBox(
                    width: captchaOpen ? screen.size.width : 304,
                    height:
                        captchaOpen ? screen.size.height : heightCaptchaClose,
                    // height: screen.size.height,
                    child: Stack(
                      children: [
                        Positioned(
                          top: captchaOpen
                              ? 0
                              : -screen.size.height / 2 +
                                  heightCaptchaClose / 2,
                          left:
                              captchaOpen ? 0 : -(screen.size.width - 304) / 2,
                          //top: 0,
                          child: Container(
                            width: screen.size.width,
                            height: screen.size.height,
                            constraints: BoxConstraints(
                              minWidth: screen.size.width,
                              minHeight: screen.size.height,
                            ),
                            decoration: BoxDecoration(
                              color: captchaOpen
                                  ? Colors.black.withOpacity(0.65)
                                  : Colors.transparent,
                            ),
                            child: const HtmlElementView(
                              viewType: 'map_element1',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
