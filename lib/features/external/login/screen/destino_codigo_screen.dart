import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/card_destino.dart';

class DestinoCodigoScreen extends ConsumerStatefulWidget {
  const DestinoCodigoScreen({super.key});

  @override
  DestinoCodigoScreenState createState() => DestinoCodigoScreenState();
}

class DestinoCodigoScreenState extends ConsumerState<DestinoCodigoScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final screen = MediaQuery.of(context);

    return AnnotatedRegion(
      value:
          isDarkMode ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              child: Image.asset(
                isDarkMode
                    ? 'assets/images/log-dark.png'
                    : 'assets/images/log-light.png',
                alignment: Alignment.topCenter,
                fit: BoxFit.cover,
              ),
            ),
            CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Container(
                    padding: EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: 108 + screen.padding.top,
                      bottom: 40,
                    ),
                    child: Column(
                      children: [
                        SvgPicture.asset(
                          isDarkMode
                              ? 'assets/icons/grupo_coril_black.svg'
                              : 'assets/icons/grupo_coril_logo.svg',
                          height: 77.847,
                          width: 260,
                        ),
                        const SizedBox(
                          height: 60,
                        ),
                        Text(
                          'Usted está intentando ingresar\ndesde otro dispositivo',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 21.6 / 18,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        Text(
                          '¿Dónde deseas recibir\nel código de verificación?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 21.6 / 18,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 54,
                        ),
                        CardDestino(
                          action: () async {
                            await ref
                                .read(loginProvider.notifier)
                                .changeTipoDestino(TipoDestino.celular);
                          },
                          iconDestino: 'assets/icons/phone_envio_icon.svg',
                          textDestino: 'Celular',
                        ),
                        const SizedBox(
                          height: 29,
                        ),
                        CardDestino(
                          action: () async {
                            await ref
                                .read(loginProvider.notifier)
                                .changeTipoDestino(TipoDestino.email);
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
          ],
        ),
      ),
    );
  }
}
