import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class TecladoPerfil extends ConsumerStatefulWidget {
  const TecladoPerfil({
    super.key,
    required this.accionTeclado,
    required this.mensajeVerificarCodigo,
    this.colorFondo = AppColors.primarioP75,
    this.widthCasilla = 62,
    this.heightCasilla = 62,
    this.espaciadoCasilla = 24,
    this.colorTeclado = const Color(0xff6D7293),
    this.xCircleLocation = 'assets/icons/x_circle.svg',
    this.backspaceLocation = 'assets/icons/backspace_perfil.svg',
    this.colorXCircle = AppColors.primario300,
    this.sizeTeclado = 75,
    this.espaciadoTeclado = 57,
    this.colorMensaje = Colors.black,
  });

  final void Function(List<String>) accionTeclado;
  final String mensajeVerificarCodigo;
  final Color colorFondo;
  final double widthCasilla;
  final double heightCasilla;
  final double espaciadoCasilla;
  final Color colorTeclado;
  final String xCircleLocation;
  final String backspaceLocation;
  final double sizeTeclado;
  final double espaciadoTeclado;
  final Color colorMensaje;
  final Color colorXCircle;

  @override
  TecladoPerfilState createState() => TecladoPerfilState();
}

class TecladoPerfilState extends ConsumerState<TecladoPerfil> {
  List<String> codigo = [];

  agregarCodigo(String nuevoCodigo) {
    if (codigo.length < 4) {
      setState(() {
        codigo.add(nuevoCodigo);
      });
      if (codigo.length == 4) {
        widget.accionTeclado(codigo);
      }
    }
  }

  quitarCodigo() {
    if (codigo.isNotEmpty) {
      setState(() {
        codigo.removeLast();
      });
    }
  }

  borrarTodoCodigo() {
    setState(() {
      codigo.clear();
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 32),
      width: 463,
      height: 540,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: widget.colorFondo,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CasillaTeclado(
                widget: widget,
                textoCasilla: codigo.isNotEmpty ? codigo[0] : '',
              ),
              SizedBox(
                width: widget.espaciadoCasilla,
              ),
              CasillaTeclado(
                widget: widget,
                textoCasilla: (codigo.length > 1) ? codigo[1] : '',
              ),
              SizedBox(
                width: widget.espaciadoCasilla,
              ),
              CasillaTeclado(
                widget: widget,
                textoCasilla: (codigo.length > 2) ? codigo[2] : '',
              ),
              SizedBox(
                width: widget.espaciadoCasilla,
              ),
              CasillaTeclado(
                widget: widget,
                textoCasilla: (codigo.length > 3) ? codigo[3] : '',
              ),
            ],
          ),
          const SizedBox(
            height: 24,
          ),
          Text(
            widget.mensajeVerificarCodigo,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Gotham',
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: widget.colorMensaje,
              height: 19.2 / 16,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
          const SizedBox(
            height: 25,
          ),
          SizedBox(
            width: 319,
            child: Column(
              children: [
                Row(
                  children: [
                    TeclaWidget(
                        widget: widget,
                        numertoTecla: '1',
                        cambioCodigo: agregarCodigo,
                        sizeTeclado: widget.sizeTeclado),
                    SizedBox(
                      width: widget.espaciadoTeclado,
                    ),
                    TeclaWidget(
                      widget: widget,
                      numertoTecla: '2',
                      cambioCodigo: agregarCodigo,
                      sizeTeclado: widget.sizeTeclado,
                    ),
                    SizedBox(
                      width: widget.espaciadoTeclado,
                    ),
                    TeclaWidget(
                      widget: widget,
                      numertoTecla: '3',
                      cambioCodigo: agregarCodigo,
                      sizeTeclado: widget.sizeTeclado,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 16,
                ),
                Row(
                  children: [
                    TeclaWidget(
                      widget: widget,
                      numertoTecla: '4',
                      cambioCodigo: agregarCodigo,
                      sizeTeclado: widget.sizeTeclado,
                    ),
                    SizedBox(
                      width: widget.espaciadoTeclado,
                    ),
                    TeclaWidget(
                      widget: widget,
                      numertoTecla: '5',
                      cambioCodigo: agregarCodigo,
                      sizeTeclado: widget.sizeTeclado,
                    ),
                    SizedBox(
                      width: widget.espaciadoTeclado,
                    ),
                    TeclaWidget(
                      widget: widget,
                      numertoTecla: '6',
                      cambioCodigo: agregarCodigo,
                      sizeTeclado: widget.sizeTeclado,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 16,
                ),
                Row(
                  children: [
                    TeclaWidget(
                      widget: widget,
                      numertoTecla: '7',
                      cambioCodigo: agregarCodigo,
                      sizeTeclado: widget.sizeTeclado,
                    ),
                    SizedBox(
                      width: widget.espaciadoTeclado,
                    ),
                    TeclaWidget(
                      widget: widget,
                      numertoTecla: '8',
                      cambioCodigo: agregarCodigo,
                      sizeTeclado: widget.sizeTeclado,
                    ),
                    SizedBox(
                      width: widget.espaciadoTeclado,
                    ),
                    TeclaWidget(
                      widget: widget,
                      numertoTecla: '9',
                      cambioCodigo: agregarCodigo,
                      sizeTeclado: widget.sizeTeclado,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 16,
                ),
                Row(
                  children: [
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          borrarTodoCodigo();
                        },
                        child: Container(
                          alignment: Alignment.center,
                          width: widget.sizeTeclado,
                          height: widget.sizeTeclado,
                          child: SvgPicture.asset(widget.xCircleLocation,
                              width: 34,
                              height: 34,
                              colorFilter: ColorFilter.mode(
                                  widget.colorXCircle, BlendMode.srcIn)),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: widget.espaciadoTeclado,
                    ),
                    TeclaWidget(
                      widget: widget,
                      numertoTecla: '0',
                      cambioCodigo: agregarCodigo,
                      sizeTeclado: widget.sizeTeclado,
                    ),
                    SizedBox(
                      width: widget.espaciadoTeclado,
                    ),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          quitarCodigo();
                        },
                        child: Container(
                          alignment: Alignment.center,
                          width: widget.sizeTeclado,
                          height: widget.sizeTeclado,
                          child: SvgPicture.asset(
                            widget.backspaceLocation,
                            width: 33,
                            height: 24,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CasillaTeclado extends ConsumerWidget {
  const CasillaTeclado({
    super.key,
    required this.widget,
    required this.textoCasilla,
  });

  final TecladoPerfil widget;
  final String textoCasilla;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
        width: widget.widthCasilla,
        height: widget.heightCasilla,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.white : AppColors.griseslight,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          textoCasilla,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w400,
            color: Colors.black,
            height: 32 / 28,
            leadingDistribution: TextLeadingDistribution.even,
          ),
        ));
  }
}

class TeclaWidget extends StatelessWidget {
  const TeclaWidget(
      {super.key,
      required this.numertoTecla,
      required this.cambioCodigo,
      required this.widget,
      required this.sizeTeclado});

  final TecladoPerfil widget;
  final String numertoTecla;
  final void Function(String) cambioCodigo;
  final double sizeTeclado;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        cambioCodigo(numertoTecla);
      },
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.zero,
        shape: const CircleBorder(),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: sizeTeclado,
            height: sizeTeclado,
            decoration: BoxDecoration(
                shape: BoxShape.circle, color: widget.colorTeclado),
          ),
          Text(
            numertoTecla,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w400,
              color: Colors.white,
              height: 32 / 28,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          )
        ],
      ),
    );
  }
}
