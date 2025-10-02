import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ContraActScreen extends ConsumerStatefulWidget {
  const ContraActScreen({super.key});

  @override
  ContraActState createState() => ContraActState();
}

class ContraActState extends ConsumerState<ContraActScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
                    const Spacer(),
                    Text(
                      'Contraseña actualizada',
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
                      height: 33,
                    ),
                    SvgPicture.asset(
                      isDarkMode
                          ? 'assets/icons/candado_contra_dark.svg'
                          : 'assets/icons/candado_contra_ligth.svg',
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    Text(
                      'Inicia sesión con la nueva contraseña',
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
                      height: 48,
                    ),
                    ButtonSession(
                      textButton: 'Iniciar sesión',
                      functionButton: () {
                        context.go('/login');
                      },
                    ),
                    const Spacer(),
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
