import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/teclado_perfil.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_celular/provider/cambiar_celular_provider.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/provider/perfil_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CodigoCelularScreen extends ConsumerStatefulWidget {
  const CodigoCelularScreen({super.key});

  @override
  CodigoCelularScreenState createState() => CodigoCelularScreenState();
}

class CodigoCelularScreenState extends ConsumerState<CodigoCelularScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final perfilState = ref.watch(perfilProvider);
    final cambiarCelularState = ref.watch(cambiarCelularProvider);
    final screen = MediaQuery.of(context);

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Container(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 40 + screen.padding.top,
                bottom: 40 + screen.padding.bottom,
              ),
              child: Column(
                children: [
                  const Spacer(),
                  SvgPicture.asset(
                    isDarkMode
                        ? 'assets/icons/grupo_coril_black.svg'
                        : 'assets/icons/grupo_coril_logo.svg',
                    height: 60,
                    width: 200,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  TecladoPerfil(
                    mensajeVerificarCodigo: perfilState.mensajeVerificarCodigo,
                    accionTeclado: (codigo) {
                      ref.read(perfilProvider.notifier).verificarCodigo(
                            codigoInternet: codigo.join(''),
                            tipoCambio: 'celular',
                            locationExito: '/perfil/cambiar-celular/exito',
                            textoCambio: cambiarCelularState.numeroTelefono,
                          );
                    },
                    colorFondo: isDarkMode ? AppColors.cardDark : Colors.white,
                    espaciadoTeclado: 46,
                    espaciadoCasilla: 24,
                    colorTeclado: isDarkMode
                        ? AppColors.appBarDark
                        : AppColors.primario300,
                    colorMensaje: isDarkMode ? Colors.white : Colors.black,
                    colorXCircle:
                        isDarkMode ? Colors.white : AppColors.primario300,
                    backspaceLocation: 'assets/icons/backspace_identidad.svg',
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    '¿No recibiste el código?',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : Colors.black,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 17,
                  ),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () {
                        ref.read(perfilProvider.notifier).enviarCodigo(
                              reenviar: true,
                              location: '',
                            );
                      },
                      child: Text(
                        'Reenviar código',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.azul2,
                          height: 20 / 15,
                          leadingDistribution: TextLeadingDistribution.even,
                          decoration: TextDecoration.underline,
                          decorationColor:
                              isDarkMode ? AppColors.ctaC300 : AppColors.azul2,
                          decorationThickness: 2.0,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
