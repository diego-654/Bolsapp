import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/external/login/widgets/input_password.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_celular/provider/cambiar_celular_provider.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/provider/perfil_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class ContraCelularScreen extends ConsumerStatefulWidget {
  const ContraCelularScreen({super.key});

  @override
  ContraCelularScreenState createState() => ContraCelularScreenState();
}

class ContraCelularScreenState extends ConsumerState<ContraCelularScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final cambiarCelularState = ref.watch(cambiarCelularProvider);

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
      appBar: CustomMenuBar(
        text: 'Mi perfil',
        onBack: () {
          context.pop();
        },
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 36,
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: 300,
                    child: Text(
                        'Para actualizar tu número de celular debes completar los siguientes pasos.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 19.2 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                        )),
                  ),
                  const SizedBox(
                    height: 46,
                  ),
                  SvgPicture.asset(
                    isDarkMode
                        ? 'assets/icons/progres_bar_dark2.svg'
                        : 'assets/icons/progres_bar2.svg',
                    height: 44,
                    width: 260,
                  ),
                  const SizedBox(
                    height: 46,
                  ),
                  SizedBox(
                    width: 220,
                    child: Text('Ingresa tu contraseña.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 21.6 / 18,
                          leadingDistribution: TextLeadingDistribution.even,
                        )),
                  ),
                  const SizedBox(
                    height: 46,
                  ),
                  InputPassword(
                      value: cambiarCelularState.password,
                      onChanged: (String password) {
                        ref
                            .read(cambiarCelularProvider.notifier)
                            .changePassword(password);
                      }),
                  const SizedBox(
                    height: 80,
                  ),
                  ButtonSession(
                    textButton: 'Confirmar',
                    functionButton: () {
                      ref.read(perfilProvider.notifier).confirmarPassword(
                            password: cambiarCelularState.password,
                            location: '/perfil/cambiar-celular/destino',
                          );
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
