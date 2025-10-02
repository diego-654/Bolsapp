import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_correo/provider/cambiar_correo_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class ExitoCorreoScreen extends ConsumerStatefulWidget {
  const ExitoCorreoScreen({super.key});

  @override
  ExitoCorreoScreenState createState() => ExitoCorreoScreenState();
}

class ExitoCorreoScreenState extends ConsumerState<ExitoCorreoScreen> {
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
                        const Flexible(
                          child: Text(
                            'Correo electrónico actualizado será evaluado.',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primarioDark,
                              height: 16.8 / 14,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 41,
                  ),
                  SvgPicture.asset(
                    isDarkMode
                        ? 'assets/icons/progres_bar_dark3.svg'
                        : 'assets/icons/progres_bar3.svg',
                    height: 44,
                    width: 260,
                  ),
                  const SizedBox(
                    height: 76,
                  ),
                  SvgPicture.asset(
                    isDarkMode
                        ? 'assets/icons/item_actualizado_dark.svg'
                        : 'assets/icons/item_actualizado.svg',
                  ),
                  const SizedBox(
                    height: 25.6,
                  ),
                  SizedBox(
                    width: 300,
                    child: Text(
                      'Estamos evaluando tu actualización requerida en tus datos, dentro de 48 hrs. nos estaremos comunicando para confirmarte.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 85,
                  ),
                  GestureDetector(
                    onTap: () {
                      context.pop();
                      context.pop();
                      context.pop();
                      context.pop();
                      ref.read(cambiarCorreoProvider.notifier).initData();
                    },
                    child: const Text(
                      'Volver actualizar',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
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
