import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_contra/providers/cambiar_contra_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class ExitoContraScreen extends ConsumerStatefulWidget {
  const ExitoContraScreen({super.key});

  @override
  ExitoContraScreenState createState() => ExitoContraScreenState();
}

class ExitoContraScreenState extends ConsumerState<ExitoContraScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
      appBar: CustomMenuBar(
        onBack: () {
          context.pop();
          context.pop();
          context.pop();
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
                top: 16,
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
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
                        const Text(
                          'Contraseña actualizada con éxito.',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primarioDark,
                            height: 16.8 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 46,
                  ),
                  const SizedBox(
                    width: 200,
                    child: Text(
                      'Tu contraseña fue actualizada con éxito',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primario300,
                        height: 24 / 20,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 53,
                  ),
                  SvgPicture.asset(
                    isDarkMode
                        ? 'assets/icons/candado_contra_dark.svg'
                        : 'assets/icons/candado_contra_ligth.svg',
                  ),
                  const SizedBox(
                    height: 49,
                  ),
                  const SizedBox(
                    width: 300,
                    child: Text(
                      'Te enviamos al correo electrónico la validación del cambio de contraseña, por favor verifica.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 45,
                  ),
                  GestureDetector(
                    onTap: () {
                      context.pop();
                      context.pop();
                      context.pop();
                      ref.read(cambiarContraProvider.notifier).initData();
                    },
                    child: const Text(
                      'Volver actualizar',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.ctaC300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.ctaC300,
                        decorationThickness: 2.0,
                      ),
                    ),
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
