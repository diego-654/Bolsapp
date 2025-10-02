import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_contra/providers/cambiar_contra_provider.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/external/login/widgets/input_password.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class CambiarContraScreen extends ConsumerStatefulWidget {
  const CambiarContraScreen({super.key});

  @override
  CambiarContraScreenState createState() => CambiarContraScreenState();
}

class CambiarContraScreenState extends ConsumerState<CambiarContraScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(cambiarContraProvider.notifier).initData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final cambiarContraState = ref.watch(cambiarContraProvider);

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
      appBar: CustomMenuBar(
        onBack: () {
          context.pop();
        },
        text: 'Mi perfil',
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 59,
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: 180,
                    child: Text(
                      'Ingresa tu nueva contraseña',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 21.6 / 18,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 46,
                  ),
                  InputPassword(
                    value: cambiarContraState.oldPassword,
                    onChanged: (value) {
                      ref
                          .read(cambiarContraProvider.notifier)
                          .changeOldPassword(value);
                    },
                    labelText: 'Contraseña actual',
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  InputPassword(
                    value: cambiarContraState.newPassword,
                    onChanged: (value) {
                      ref
                          .read(cambiarContraProvider.notifier)
                          .changeNewPassword(value);
                    },
                    labelText: 'Nueva contraseña',
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  InputPassword(
                    value: cambiarContraState.confirmNewPassword,
                    onChanged: (value) {
                      ref
                          .read(cambiarContraProvider.notifier)
                          .changeConfirmNewPassword(value);
                    },
                    labelText: 'Confirmar nueva contraseña',
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '•',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      SizedBox(
                        width: 290,
                        child: Text(
                          'La contraseña debe contener un mínimo de 8 caracteres, una mayúscula y un número',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 16.8 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 69,
                  ),
                  ButtonSession(
                    inactivo: cambiarContraState.newPassword !=
                            cambiarContraState.confirmNewPassword ||
                        cambiarContraState.newPassword == '',
                    textButton: 'Continuar',
                    functionButton: () {
                      ref.read(cambiarContraProvider.notifier).verifyForm();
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
