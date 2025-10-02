import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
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
import 'package:url_launcher/url_launcher.dart';
import 'package:sab_bolsapp/features/shared/html/android.dart'
    if (dart.library.html) 'package:sab_bolsapp/features/shared/html/web.dart'
    as html;

class LoginMobileView extends ConsumerStatefulWidget {
  const LoginMobileView({super.key});

  @override
  LoginMobileViewState createState() => LoginMobileViewState();
}

class LoginMobileViewState extends ConsumerState<LoginMobileView> {
  bool captcha = false;
  dynamic subscription;
  ScrollController scrollController = ScrollController();
  String codigoTipoDocumento = '';

  @override
  void initState() {
    if (kIsWeb) {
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

            setState(() {
              captcha = true;
            });
          },
        );
      });
    }

    super.initState();
  }

  @override
  void dispose() {
    if (kIsWeb) {
      html.cancel(subscription);
    }
    super.dispose();
  }

  bool captchaOpen = false;

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final screen = MediaQuery.of(context);

    return AnnotatedRegion(
      value:
          isDarkMode ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        // resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            SizedBox.expand(
              child: Image.asset(
                isDarkMode
                    ? 'assets/images/log-dark.png'
                    : 'assets/images/log-light.png',
                alignment: Alignment.topCenter,
                fit: BoxFit.cover,
              ),
            ),
            CustomScrollView(
              controller: scrollController,
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.only(
                          left: 16,
                          right: 16,
                          top: 99 + screen.padding.top,
                        ),
                        alignment: Alignment.topCenter,
                        child: Container(
                          constraints: const BoxConstraints(
                            maxWidth: 382,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              kIsWeb
                                  ? Image.asset(
                                      isDarkMode
                                          ? 'assets/images/logo_coril_dark.png'
                                          : 'assets/images/logo_coril.png',
                                      alignment: Alignment.topCenter,
                                      fit: BoxFit.cover,
                                    )
                                  : SvgPicture.asset(
                                      isDarkMode
                                          ? 'assets/icons/grupo_coril_black.svg'
                                          : 'assets/icons/grupo_coril_logo.svg',
                                      height: 77.847,
                                      width: 260,
                                    ),
                              const SizedBox(
                                height: 83,
                              ),
                              const SelectorTipoUsuario(),
                              if (loginState.tipoUsuario == TipoUsuario.empresa)
                                const SizedBox(
                                  height: 38,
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
                              const SizedBox(
                                height: 32,
                              ),
                              Row(
                                children: [
                                  SelectorTipoDocumento(
                                    tipoDocumento: loginState.tipoDocumento,
                                    onChangedTipoDocumento: (tipoDocumento) {
                                      //er
                                      codigoTipoDocumento =
                                          tipoDocumento.codigo;
                                      // // print(
                                      //     'codigoTipoDocumento: ${codigoTipoDocumento}');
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
                                          loginState.numeroDocumento.length >=
                                              8,
                                      numeroDocumento:
                                          loginState.numeroDocumento,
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
                                height: 32,
                              ),
                              if (kIsWeb)
                                const SizedBox(
                                  height: 70 + 32,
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
                                  Expanded(
                                    child: Text.rich(
                                      TextSpan(
                                        text:
                                            'Para continuar debe aceptar los ', // Texto inicial
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                          color: isDarkMode
                                              ? Colors.white
                                              : AppColors.primario300,
                                          height: 19.2 / 16,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: 'términos y condiciones.',
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.ctaC300,
                                              height: 16 / 16,
                                              decoration:
                                                  TextDecoration.underline,
                                              decorationColor:
                                                  AppColors.ctaC300,
                                            ),
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () {
                                                context
                                                    .push('/perfil/term-cond');
                                              },
                                          ),
                                        ],
                                      ),
                                      textAlign: TextAlign
                                          .start, // Alineación a la izquierda
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 46,
                              ),
                              ButtonSession(
                                inactivo: loginState.botonInactivo ||
                                    (!captcha && kIsWeb),
                                textButton: 'Iniciar sesión',
                                functionButton: () {
                                  ref.read(loginProvider.notifier).login();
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
                                  GestureDetector(
                                    onTap: () {
                                      AppRouter.push(
                                          '/recuperar-contra/buscar');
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
                                  )
                                ],
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                              GestureDetector(
                                onTap: () async {
                                  final Uri url = Uri.parse(
                                      'https://onboarding.grupocoril.com/crear-cuenta/');

                                  if (!await launchUrl(url)) {
                                    throw Exception('Could not launch $url');
                                  }
                                },
                                child: Text(
                                  'Soy nuevo, crear cuenta',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: isDarkMode
                                        ? AppColors.secundariosSec03
                                        : AppColors.ctaC300,
                                    height: 1,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                    decoration: TextDecoration.underline,
                                    decorationThickness: 4.0,
                                    decorationColor: isDarkMode
                                        ? AppColors.secundariosSec03
                                        : AppColors.ctaC300,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 50 + screen.padding.bottom,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (kIsWeb)
                        Positioned(
                          top: captchaOpen
                              ? scrollController.offset
                              : loginState.tipoUsuario == TipoUsuario.persona
                                  ? 520
                                  : 612,
                          left: captchaOpen ? 0 : (screen.size.width - 304) / 2,
                          child: SizedBox(
                            width: captchaOpen ? screen.size.width : 304,
                            height: captchaOpen
                                ? screen.size.height
                                : heightCaptchaClose,
                            child: Stack(
                              children: [
                                Positioned(
                                  top: captchaOpen
                                      ? 0
                                      : -screen.size.height / 2 +
                                          heightCaptchaClose / 2,
                                  left: captchaOpen
                                      ? 0
                                      : -(screen.size.width - 304) / 2,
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
          ],
        ),
      ),
    );
  }
}
