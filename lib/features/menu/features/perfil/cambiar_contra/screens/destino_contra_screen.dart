import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/cambiar_contra/providers/cambiar_contra_provider.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/card_destino.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class DestinoContraScreen extends ConsumerStatefulWidget {
  const DestinoContraScreen({super.key});

  @override
  DestinoContraScreenState createState() => DestinoContraScreenState();
}

class DestinoContraScreenState extends ConsumerState<DestinoContraScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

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
                top: 56,
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: 240,
                    child: Text(
                      '¿Dónde te gustaría recibir el código de validación?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 24 / 20,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 88,
                  ),
                  CardDestino(
                    action: () {
                      ref
                          .read(cambiarContraProvider.notifier)
                          .changeTipoDestino(TipoDestino.celular);
                      ref.read(cambiarContraProvider.notifier).enviarCodigo();
                    },
                    iconDestino: 'assets/icons/phone_envio_icon.svg',
                    textDestino: 'Celular',
                  ),
                  const SizedBox(
                    height: 29,
                  ),
                  CardDestino(
                    action: () async {
                      ref
                          .read(cambiarContraProvider.notifier)
                          .changeTipoDestino(TipoDestino.email);
                      await ref
                          .read(cambiarContraProvider.notifier)
                          .enviarCodigo();
                    },
                    iconDestino: 'assets/icons/mail_envio_icon.svg',
                    textDestino: 'Correo electrónico',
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
