import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/estado_cuenta/providers/estado_cuenta_provider.dart';
import 'package:sab_bolsapp/features/estado_cuenta/widgets/selector_mes.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_check.dart';

class EstadoCuentaWebView extends ConsumerStatefulWidget {
  const EstadoCuentaWebView({super.key});

  @override
  EstadoCuentaWebState createState() => EstadoCuentaWebState();
}

class EstadoCuentaWebState extends ConsumerState<EstadoCuentaWebView> {
  @override
  Widget build(BuildContext context) {
    final dataMesState = ref.watch(estadoCuentaProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.only(
              top: 24,
              bottom: 12,
            ),
            margin: const EdgeInsets.only(
              left: 32,
              right: 32,
            ),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isDarkMode ? AppColors.primarioLight : AppColors.azul4,
                  width: 0.5,
                ),
              ),
            ),
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 14,
                  leadingDistribution: TextLeadingDistribution.even,
                  height: 19.2 / 16,
                  fontWeight: FontWeight.w400,
                ),
                children: [
                  TextSpan(
                    text: 'Mi posición actual ',
                    style: TextStyle(
                      color: isDarkMode
                          ? AppColors.primarioLight
                          : AppColors.primarioLight,
                    ),
                  ),
                  TextSpan(
                    text: ' /  Estado de cuenta',
                    style: TextStyle(
                      color:
                          isDarkMode ? AppColors.white : AppColors.primario300,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.only(
                      left: 24,
                      right: 24,
                      top: 46,
                      bottom: 40,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          constraints: const BoxConstraints(
                            maxWidth: 806,
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Completa los datos para enviar tu\nestado de cuenta.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 19.2 / 16,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              const SizedBox(
                                height: 51,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              width: 36,
                                              height: 36,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                color: isDarkMode
                                                    ? AppColors.backgroundDark
                                                    : AppColors.white,
                                              ),
                                              child: Center(
                                                child: SvgPicture.asset(
                                                  'assets/icons/calendar_cuentas.svg',
                                                  height: 20.5,
                                                  width: 20.5,
                                                  colorFilter: ColorFilter.mode(
                                                    isDarkMode
                                                        ? AppColors
                                                            .secundariosSec08
                                                        : AppColors
                                                            .primariosLightPri5,
                                                    BlendMode.srcIn,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 12,
                                            ),
                                            Text(
                                              'Seleccione el mes:',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                color: isDarkMode
                                                    ? Colors.white
                                                    : AppColors.primario300,
                                                height: 19.2 / 16,
                                                leadingDistribution:
                                                    TextLeadingDistribution
                                                        .even,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 16,
                                        ),
                                        SelectorMes(
                                          dataMes: dataMesState.dataMes,
                                          dataMeses: dataMesState.dataMeses,
                                          onChangedDataMes: (dataMes) {
                                            ref
                                                .read(estadoCuentaProvider
                                                    .notifier)
                                                .changeDataMes(dataMes);
                                          },
                                        ),
                                        const SizedBox(
                                          height: 2,
                                        ),
                                        Container(
                                          alignment: Alignment.bottomLeft,
                                          child: Text(
                                            'Los estados de cuenta corresponden a los últimos 12 meses',
                                            textAlign: TextAlign.start,
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                              color: dataMesState.dataMes ==
                                                      null
                                                  ? AppColors.primarioLight
                                                  : isDarkMode
                                                      ? AppColors.white
                                                      : AppColors.primario300,
                                              height: 14.4 / 12,
                                              leadingDistribution:
                                                  TextLeadingDistribution.even,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 42,
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              width: 36,
                                              height: 36,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                color: isDarkMode
                                                    ? AppColors.backgroundDark
                                                    : AppColors.white,
                                              ),
                                              child: Center(
                                                child: SvgPicture.asset(
                                                  'assets/icons/mail_envio_icon.svg',
                                                  height: 20.5,
                                                  width: 20.5,
                                                  colorFilter: ColorFilter.mode(
                                                    isDarkMode
                                                        ? AppColors
                                                            .secundariosSec08
                                                        : AppColors
                                                            .primariosLightPri5,
                                                    BlendMode.srcIn,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 12,
                                            ),
                                            Text(
                                              'Correo electrónico registrado:',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                color: isDarkMode
                                                    ? Colors.white
                                                    : AppColors.primario300,
                                                height: 19.2 / 16,
                                                leadingDistribution:
                                                    TextLeadingDistribution
                                                        .even,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 16,
                                        ),
                                        Container(
                                          height: 58,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                          ),
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: isDarkMode
                                                  ? AppColors.primarioLight
                                                  : AppColors.ctaC300,
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                'Correo electrónico',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: isDarkMode
                                                      ? AppColors.primarioLight
                                                      : AppColors.ctaC300,
                                                  height: 14.4 / 12,
                                                  leadingDistribution:
                                                      TextLeadingDistribution
                                                          .even,
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 6,
                                              ),
                                              Text(
                                                dataMesState.cuentaEmail,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w400,
                                                  color: isDarkMode
                                                      ? AppColors.primarioLight
                                                      : AppColors.primario300,
                                                  height: 16 / 16,
                                                  leadingDistribution:
                                                      TextLeadingDistribution
                                                          .even,
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Container(
                                          alignment: Alignment.bottomLeft,
                                          child: Text(
                                            'Correo electrónico registrado al crear cuenta',
                                            style: TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w400,
                                              color: isDarkMode
                                                  ? AppColors.secundariosSec08
                                                  : AppColors.primario300,
                                              height: 10 / 10,
                                              leadingDistribution:
                                                  TextLeadingDistribution.even,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              const SizedBox(
                                height: 56,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomCheck(
                                    size: 30,
                                    value: dataMesState.aceptoTerminos,
                                    onChanged: (bool value) {
                                      ref
                                          .read(estadoCuentaProvider.notifier)
                                          .changeAceptoTerminos(value);
                                    },
                                    borderLight: AppColors.primario300,
                                  ),
                                  const SizedBox(
                                    width: 16,
                                  ),
                                  RichText(
                                    text: TextSpan(
                                      text: 'Acepto los ',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                        height: 16.8 / 14,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                      children: <TextSpan>[
                                        const TextSpan(
                                          text: 'términos y condiciones',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.ctaC300,
                                          ),
                                        ),
                                        TextSpan(
                                          text:
                                              ' y para el\nenvío del estado de cuenta.',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: isDarkMode
                                                ? Colors.white
                                                : AppColors.primario300,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              const SizedBox(
                                height: 48,
                              ),
                              ButtonSession(
                                inactivo: dataMesState.buttonDisabled,
                                textButton: 'Envíar',
                                functionButton: () {
                                  ref
                                      .read(estadoCuentaProvider.notifier)
                                      .generateEECC();
                                },
                              ),
                            ],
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
