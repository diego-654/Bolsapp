import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_check.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class OrdNInmeTermCondScreen extends ConsumerStatefulWidget {
  const OrdNInmeTermCondScreen({super.key});

  @override
  OrdNInmeTermCondScreenState createState() => OrdNInmeTermCondScreenState();
}

class OrdNInmeTermCondScreenState
    extends ConsumerState<OrdNInmeTermCondScreen> {
  bool isChecked = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Ingreso de ordenes no inmediatas',
        onBack: () {
          AppRouter.pop('/menu-dashboard');
        },
      ),
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                top: 42,
                bottom: 40,
              ),
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: isDarkMode
                          ? AppColors.backgroundDark
                          : AppColors.casiBlanco2,
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/icons/line_chart_up_03.svg',
                        height: 36.57,
                        width: 36.57,
                        colorFilter: ColorFilter.mode(
                          isDarkMode
                              ? AppColors.secundariosSec08
                              : AppColors.primario300,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Text(
                    'Ingreso de órdenes\nno inmediatas',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 37,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      'Contrary to popular belief, Lorem Ipsum is not simply text. It has roots in a piece of classical Latin literature from 45 BC, making it over 2000 years old. Richard McClintock, a Latin professor at Hampden-Sydney College in Virginia, looked up one of the more obscure Latin.\n\nwords.consectetur, from a Lorem Ipsum passage, and going through the cites of the word in classical literature, discovered the undoubtable source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of "de Finibus Bonorum et Malorum.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: isDarkMode ? Colors.white : AppColors.grisColor,
                        height: 21.6 / 16,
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
                        value: isChecked,
                        onChanged: (bool? value) {
                          setState(() {
                            isChecked = value!;
                          });
                        },
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Acepto los ',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color:
                                isDarkMode ? Colors.white : AppColors.grisColor,
                            height: 16.8 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: 'términos y condiciones',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: isDarkMode
                                    ? AppColors.estadoAdvertencia
                                    : AppColors.ctaC300,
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
                                    : AppColors.grisColor,
                                height: 16.8 / 14,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 74,
                  ),
                  ButtonSession(
                    inactivo: !isChecked,
                    textButton: 'Continuar',
                    functionButton: () {
                      AppRouter.push('/ord-no-inme/ingreso');
                    },
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
