import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/estado_cuenta/providers/estado_cuenta_provider.dart';
import 'package:sab_bolsapp/features/estado_cuenta/widgets/selector_mes.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_check.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class EstadoCuentaMobileView extends ConsumerStatefulWidget {
  const EstadoCuentaMobileView({super.key});

  @override
  EstadoCuentaMobileState createState() => EstadoCuentaMobileState();
}

class EstadoCuentaMobileState extends ConsumerState<EstadoCuentaMobileView> {
  @override
  Widget build(BuildContext context) {
    final dataMesState = ref.watch(estadoCuentaProvider);
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
      appBar: CustomMenuBar(
        text: 'Estado de cuenta',
        onBack: () {
          AppRouter.pop('/dashboard');
        },
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 32,
                bottom: 40,
              ),
              child: Column(
                children: [
                  dataMesState.enviado
                      ? Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              height: 63,
                              width: double.infinity,
                              constraints: const BoxConstraints(
                                maxWidth: 382,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.estadoExito03,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/check_circle.svg',
                                    height: 24,
                                    width: 24,
                                    colorFilter: const ColorFilter.mode(
                                      AppColors.primarioDark,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 7,
                                  ),
                                  const Text(
                                    'Estado de cuenta enviado con éxito.',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.primarioDark,
                                      height: 16.8 / 14,
                                      leadingDistribution:
                                          TextLeadingDistribution.even,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 35,
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            Container(
                              width: double.infinity,
                              constraints: const BoxConstraints(
                                maxWidth: 272,
                              ),
                              child: Text(
                                'Completa los datos para enviar tu estado de cuenta.',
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
                            ),
                            const SizedBox(
                              height: 32,
                            ),
                          ],
                        ),
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: isDarkMode
                              ? AppColors.backgroundDark
                              : AppColors.casiBlanco2,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/icons/calendar_cuentas.svg',
                            height: 20.5,
                            width: 20.5,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.secundariosSec08
                                  : AppColors.primariosLightPri5,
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
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 19.2 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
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
                          .read(estadoCuentaProvider.notifier)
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
                        color: isDarkMode
                            ? AppColors.primarioLight
                            : AppColors.primario300,
                        height: 14.4 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 45,
                  ),
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: isDarkMode
                              ? AppColors.backgroundDark
                              : AppColors.casiBlanco2,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/icons/mail_envio_icon.svg',
                            height: 20.5,
                            width: 20.5,
                            colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.secundariosSec08
                                  : AppColors.primariosLightPri5,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                      Text(
                        'Seleccione el correo electrónico:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 19.2 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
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
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isDarkMode
                            ? AppColors.primarioDarkPri7
                            : AppColors.plomo9,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Correo electrónico',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? AppColors.primarioDarkPri7
                                : AppColors.plomo9,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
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
                                ? AppColors.primarioDarkPri7
                                : AppColors.plomo9,
                            height: 16 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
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
                            ? AppColors.primarioDarkPri7
                            : AppColors.plomo9,
                        height: 10 / 10,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 40,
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
                      GestureDetector(
                        onTap: () {
                          context.push('/perfil/term-cond');
                        },
                        child: RichText(
                          text: TextSpan(
                            text: 'Acepto los ',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 16.8 / 14,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                            children: [
                              const TextSpan(
                                text: 'términos y condiciones',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.ctaC300,
                                  height: 16.8 / 14,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              TextSpan(
                                text: ' y para el\nenvío del estado de cuenta.',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 16.8 / 14,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 62,
                  ),
                  ButtonSession(
                    inactivo: dataMesState.buttonDisabled,
                    textButton: 'Envíar',
                    functionButton: () {
                      // ref.read(estadosCuentaProvider.notifier).sendCuenta();
                      ref.read(estadoCuentaProvider.notifier).generateEECC();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
