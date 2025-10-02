import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/provider/perfil_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/card_destino.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class DestinoCelularScreen extends ConsumerStatefulWidget {
  const DestinoCelularScreen({super.key});

  @override
  DestinoCelularScreenState createState() => DestinoCelularScreenState();
}

class DestinoCelularScreenState extends ConsumerState<DestinoCelularScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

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
                    width: 240,
                    child: Text(
                        '¿Dónde te gustaría recibir el código de validación?',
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
                    height: 58,
                  ),
                  CardDestino(
                      action: () {
                        ref
                            .read(perfilProvider.notifier)
                            .changeTipoDestino(TipoDestino.celular);
                        ref.read(perfilProvider.notifier).enviarCodigo(
                            location: '/perfil/cambiar-celular/codigo');
                      },
                      iconDestino: 'assets/icons/phone_envio_icon.svg',
                      textDestino: 'Celular'),
                  const SizedBox(
                    height: 29,
                  ),
                  CardDestino(
                      action: () {
                        ref
                            .read(perfilProvider.notifier)
                            .changeTipoDestino(TipoDestino.email);
                        ref.read(perfilProvider.notifier).enviarCodigo(
                              location: '/perfil/cambiar-celular/codigo',
                            );
                      },
                      iconDestino: 'assets/icons/mail_envio_icon.svg',
                      textDestino: 'Correo electrónico'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
