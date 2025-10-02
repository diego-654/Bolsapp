import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/external/login/widgets/input_password.dart';
import 'package:sab_bolsapp/features/external/recuperar-contra/providers/recuperar_contra_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class NuevaContraScreen extends ConsumerStatefulWidget {
  const NuevaContraScreen({super.key});

  @override
  NuevaContraState createState() => NuevaContraState();
}

class NuevaContraState extends ConsumerState<NuevaContraScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final recuperarContraState = ref.watch(recuperarContraProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final screen = MediaQuery.of(context);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/login');
      },
      child: Scaffold(
        backgroundColor:
            isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Container(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 50 + screen.padding.top,
                  bottom: 50 + screen.padding.bottom,
                ),
                child: Column(
                  children: [
                    Text(
                      'Ingresa tu nueva contraseña',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 24 / 20,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    SvgPicture.asset(
                      isDarkMode
                          ? 'assets/icons/nueva-contra-dark.svg'
                          : 'assets/icons/nueva-contra-ligth.svg',
                    ),
                    const SizedBox(
                      height: 23.74,
                    ),
                    InputPassword(
                      value: recuperarContraState.newPassword,
                      onChanged: (value) {
                        ref
                            .read(recuperarContraProvider.notifier)
                            .changeNewPassword(value);
                      },
                      labelText: 'Contraseña',
                    ),
                    const SizedBox(
                      height: 32,
                    ),
                    InputPassword(
                      value: recuperarContraState.confirmNewPassword,
                      onChanged: (value) {
                        ref
                            .read(recuperarContraProvider.notifier)
                            .changeConfirmNewPassword(value);
                      },
                      labelText: 'Confirme contraseña',
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'La contraseña debe contener un mínimo de 8\ncaractéres, una mayúscula y un número.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 16.8 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(
                      height: 64,
                    ),
                    ButtonSession(
                      inactivo: recuperarContraState.newPassword !=
                              recuperarContraState.confirmNewPassword ||
                          recuperarContraState.newPassword == '',
                      textButton: 'Siguiente',
                      functionButton: () {
                        ref
                            .read(recuperarContraProvider.notifier)
                            .changePassword();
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
