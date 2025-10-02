import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_celular/provider/cambiar_celular_provider.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_celular/widgets/selector_phone.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/widgets/input_info.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class CambiarCelularScreen extends ConsumerStatefulWidget {
  const CambiarCelularScreen({super.key});

  @override
  CambiarCelularScreenState createState() => CambiarCelularScreenState();
}

class CambiarCelularScreenState extends ConsumerState<CambiarCelularScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(cambiarCelularProvider.notifier).initData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final cambiarCelularState = ref.watch(cambiarCelularProvider);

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
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 46,
                  ),
                  SvgPicture.asset(
                    isDarkMode
                        ? 'assets/icons/progres_bar_dark1.svg'
                        : 'assets/icons/progres_bar1.svg',
                    height: 44,
                    width: 260,
                  ),
                  const SizedBox(
                    height: 46,
                  ),
                  SizedBox(
                    width: 180,
                    child: Text(
                      'Actualiza tu número de celular.',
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
                  Row(
                    children: [
                      const SizedBox(
                        width: 164,
                        child: SelectorPhone(),
                      ),
                      const SizedBox(
                        width: 14,
                      ),
                      Expanded(
                        child: InputInfo(
                          check: true,
                          value: cambiarCelularState.numeroTelefono,
                          onChanged: (String numeroTelefono) {
                            ref
                                .read(cambiarCelularProvider.notifier)
                                .changeNumeroTelefono(numeroTelefono);
                          },
                          labelText: 'Nro de celular',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 80,
                  ),
                  ButtonSession(
                    textButton: 'Actualizar',
                    functionButton: () {
                      context.push('/perfil/cambiar-celular/contra');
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
