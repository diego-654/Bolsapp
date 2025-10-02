import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_contra/providers/cambiar_contra_provider.dart';
import 'package:sab_bolsapp/features/external/login/widgets/teclado_perfil.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CodigoContraScreen extends ConsumerStatefulWidget {
  const CodigoContraScreen({super.key});

  @override
  CodigoContraScreenState createState() => CodigoContraScreenState();
}

class CodigoContraScreenState extends ConsumerState<CodigoContraScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final cambiarContraState = ref.watch(cambiarContraProvider);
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
                   mensajeVerificarCodigo:cambiarContraState.mensajeVerificarCodigo ,
                    accionTeclado: (codigo) {
                      ref
                          .read(cambiarContraProvider.notifier)
                          .verificarCodigo(codigo.join(''));
                    },
                    colorFondo: isDarkMode ? AppColors.cardDark : Colors.white,
                    colorMensaje: isDarkMode ? Colors.white : Colors.black,
                    widthCasilla: 62,
                    heightCasilla: 62,
                    espaciadoTeclado: 46,
                    espaciadoCasilla: 24,
                    colorTeclado: isDarkMode
                        ? AppColors.appBarDark
                        : AppColors.primario300,
                    xCircleLocation: 'assets/icons/close_circle_identidad.svg',
                    backspaceLocation: 'assets/icons/backspace_identidad.svg',
                    colorXCircle:
                        isDarkMode ? Colors.white : AppColors.primario300,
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
                        ref.read(cambiarContraProvider.notifier).enviarCodigo(reenviar: true);
                      },
                      child: Text(
                        'Reenviar código',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color:
                              isDarkMode ? AppColors.ctaC300 : AppColors.azul2,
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
