import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class InicioTermCondScreen extends ConsumerStatefulWidget {
  const InicioTermCondScreen({super.key});

  @override
  InicioTermCondState createState() => InicioTermCondState();
}

class InicioTermCondState extends ConsumerState<InicioTermCondScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final bolsappInicioState = ref.watch(bolsappInicioProvider);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/home');
      },
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Container(
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 50,
                    bottom: 50,
                  ),
                  color: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/bolsapp_icon.svg',
                            height: 48.6,
                            width: 48.6,
                          ),
                          const SizedBox(
                            width: 15,
                          ),
                          Text(
                            'Bolsapp',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 24 / 20,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Text(
                        bolsappInicioState.textoTerm,
                        textAlign: TextAlign.justify,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: isDarkMode ? Colors.white : AppColors.grisColor,
                          height: 21.6 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      GestureDetector(
                        onTap: () {
                          context.go('/bolsapp-home');
                        },
                        child: Container(
                          height: 58,
                          width: 312,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            gradient: isDarkMode
                                ? const LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: [
                                      Color(0xFF3DC0EA), // #3DC0EA
                                      Color(0xFF08307E), // #08307E
                                    ],
                                    stops: [0.0922, 0.9935],
                                    transform: GradientRotation(267.94 *
                                        3.141592653589793 /
                                        180), // Convert degrees to radians
                                  )
                                : const LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color(0xFF3DC0EA),
                                      Color(0xFF3DA1EA),
                                      Color(0xFF1D86E7),
                                    ],
                                    stops: [0.0, 0.5683, 1.0831],
                                    transform: GradientRotation(269.69 *
                                        3.141592653589793 /
                                        180), // Convert degrees to radians
                                  ),
                          ),
                          child: const Center(
                            child: Text(
                              'Continuar',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                                height: 16 / 16,
                                leadingDistribution: TextLeadingDistribution.even,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
