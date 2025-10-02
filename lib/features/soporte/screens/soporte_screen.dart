import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:sab_bolsapp/features/soporte/provider/soporte_provider.dart';

class SoporteScreen extends ConsumerStatefulWidget {
  const SoporteScreen({super.key});

  @override
  SoporteScreenState createState() => SoporteScreenState();
}

class SoporteScreenState extends ConsumerState<SoporteScreen> {
  final TextEditingController controller = TextEditingController();
  final focusNode = FocusNode();
  bool hasFocus = false;

  @override
  void initState() {
    super.initState();
    focusNode.addListener(_handleFocusChange);

    Future.microtask(() {
      ref.read(soporteProvider.notifier).initData();
    });
  }

  void _handleFocusChange() {
    setState(() {
      hasFocus = focusNode.hasFocus;
    });
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final soporteState = ref.watch(soporteProvider);

    controller.value = controller.value.copyWith(
      selection: TextSelection.collapsed(
        offset: controller.selection.end,
      ),
    );

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/home');
      },
      child: Scaffold(
        appBar: CustomMenuBar(
          onBack: () {
            context.go('/home');
          },
          text: 'Contáctanos',
        ),
        backgroundColor:
            !isDarkMode ? Colors.white : AppColors.primariosDarkPri4,
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Container(
                padding: const EdgeInsets.only(
                  left: 33,
                  right: 33,
                  top: 28,
                  bottom: 40,
                ),
                child: Column(
                  children: [
                    if (soporteState.mensajeEnviado)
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
                            SvgPicture.asset('assets/icons/check_circle.svg',
                                height: 24,
                                width: 24,
                                colorFilter: const ColorFilter.mode(
                                    AppColors.primarioDark, BlendMode.srcIn)),
                            const SizedBox(
                              width: 7,
                            ),
                            Flexible(
                              child: Text(
                                soporteState.mensajeExito,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primarioDark,
                                  height: 16.8 / 14,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    SvgPicture.asset(
                      isDarkMode
                          ? 'assets/icons/soporte_dark.svg'
                          : 'assets/icons/soporte_mobile.svg',
                      width: 255,
                      height: 230,
                    ),
                    const SizedBox(
                      height: 31,
                    ),
                    Text(
                      ' Un asesor especializado se pondrá\nen contacto con usted a la brevedad.',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(
                      height: 32,
                    ),
                    Container(
                      padding: EdgeInsets.only(
                        left: 16,
                        top: 10,
                        bottom:
                            (controller.value.text == '' && !hasFocus) ? 15 : 0,
                      ),
                      height: 155,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primarioLight),
                        color: isDarkMode
                            ? AppColors.primariosDarkPri4
                            : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextFormField(
                        onTapOutside: (event) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                        onChanged: (text) {
                          ref.read(soporteProvider.notifier).changeTexto(text);
                        },
                        controller: controller,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          labelText: 'Déjanos un mensaje',
                          labelStyle: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primarioLight,
                            height: 16 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                          floatingLabelStyle: TextStyle(
                            color: AppColors.secundariosSec03,
                            fontSize: 12,
                            height: 14.4 / 12,
                            fontWeight: FontWeight.w400,
                          ),
                          contentPadding: EdgeInsetsDirectional.zero,
                        ),
                        focusNode: focusNode,
                      ),
                    ),
                    const SizedBox(
                      height: 59,
                    ),
                    ButtonSession(
                      inactivo: controller.value.text.isEmpty,
                      textButton: 'Enviar',
                      functionButton: () {
                        ref.read(soporteProvider.notifier).sendEmailToSoporte();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
