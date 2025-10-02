import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/external/login/widgets/input_numero_documento.dart';
import 'package:sab_bolsapp/features/external/login/widgets/selector_tipo_documento.dart';
import 'package:sab_bolsapp/features/external/recuperar-contra/providers/recuperar_contra_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_check_select.dart';

class RecuperarContraScreen extends ConsumerStatefulWidget {
  const RecuperarContraScreen({super.key});

  @override
  RecuperarContraState createState() => RecuperarContraState();
}

class RecuperarContraState extends ConsumerState<RecuperarContraScreen> {
  // Definir la variable de tipoDocumento globalmente para mantener el valor
  String codigoTipoDocumento = '';


  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(recuperarContraProvider.notifier).initData();
      ref.read(recuperarContraProvider.notifier).listarDocumentosIdentidad();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final recuperarContraState = ref.watch(recuperarContraProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final screen = MediaQuery.of(context);

    //var codigoTipoDocumento='';
    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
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
                  Text(
                    '¿Olvidaste tu contraseña?',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 24 / 20,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 33,
                  ),
                  SvgPicture.asset(
                    isDarkMode
                        ? 'assets/icons/nueva-contra-dark.svg'
                        : 'assets/icons/nueva-contra-ligth.svg',
                  ),
                  const SizedBox(
                    height: 33,
                  ),
                  Text(
                    'Verificación de seguridad',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  Text(
                    'Por favor ingresa tu documento de identidad',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  Container(
                    constraints: const BoxConstraints(
                      maxWidth: 382,
                    ),
                    width: double.infinity,
                    child: Row(
                      children: [
                        SelectorTipoDocumento(
                          tipoDocumento: recuperarContraState.tipoDocumento,
                          tiposDocumentos: recuperarContraState.tiposDocumentos,
                          onChangedTipoDocumento: (tipoDocumento) {

                            codigoTipoDocumento = tipoDocumento.codigo;
                            ref
                                .read(recuperarContraProvider.notifier)
                                .changeTipoDocumento(tipoDocumento);
                            setState(() {});
                          },
                        ),
                        const SizedBox(
                          width: 14,
                        ),
                        Expanded(
                          child: InputNumeroDocumento(
                            check: recuperarContraState.check,
                            numeroDocumento: recuperarContraState.numeroDocumento,
                            onChangedNumeroDocumento: (value) {
                              ref.read(recuperarContraProvider.notifier).changeNumeroDocumento(value);
                            },
                            codigoTipoDocumento: codigoTipoDocumento,
                          ),
                        ),
                      ],
                    ),
                  ),
                  !recuperarContraState.check
                      ? const SizedBox(
                          height: 54,
                        )
                      : Column(
                          children: [
                            const SizedBox(
                              height: 24,
                            ),
                            Text(
                              '¿A dónde deseas recibir el código de\nvalidación?',
                              textAlign: TextAlign.center,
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
                            const SizedBox(
                              height: 22,
                            ),
                            GestureDetector(
                              onTap: () {
                                ref
                                    .read(recuperarContraProvider.notifier)
                                    .changeTipoDestino(TipoDestino.email);
                              },
                              child: SizedBox(
                                width: 295,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomCheckSelect(
                                      isSelected:
                                          recuperarContraState.tipoDestino ==
                                              TipoDestino.email,
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Correo',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400,
                                          color: isDarkMode
                                              ? Colors.white
                                              : AppColors.primario300,
                                          height: 19.2 / 16,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 14,
                            ),
                            GestureDetector(
                              onTap: () {
                                ref
                                    .read(recuperarContraProvider.notifier)
                                    .changeTipoDestino(TipoDestino.celular);
                              },
                              child: SizedBox(
                                width: 295,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomCheckSelect(
                                      isSelected:
                                          recuperarContraState.tipoDestino ==
                                              TipoDestino.celular,
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      'Celular',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                        height: 19.2 / 16,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 41,
                            ),
                          ],
                        ),
                  ButtonSession(
                    inactivo: !recuperarContraState.check,
                    textButton: 'Siguiente',
                    functionButton: () {
                      ref.read(recuperarContraProvider.notifier).enviarCodigo();
                    },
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
