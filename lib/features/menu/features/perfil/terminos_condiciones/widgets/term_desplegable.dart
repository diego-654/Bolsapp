import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'dart:math' as math;

import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class TermDesplegable extends ConsumerStatefulWidget {
  const TermDesplegable(
      {super.key, required this.tituloTexto, required this.textoContenido});

  final String tituloTexto;
  final String textoContenido;

  @override
  TermDesplegableState createState() => TermDesplegableState();
}

class TermDesplegableState extends ConsumerState<TermDesplegable> {
  bool isExpanded = false;
  final GlobalKey _key = GlobalKey();

  @override
  void initState() {
    super.initState();
  }

  double get heightContent {
    if (_key.currentContext != null) {
      final RenderBox renderBox =
          _key.currentContext!.findRenderObject() as RenderBox;
      return renderBox.size.height;
    }

    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isDarkMode ? AppColors.white : AppColors.primario300,
                width: 1.0,
              ),
            ),
          ),
          child: TextButton(
            onPressed: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            style: TextButton.styleFrom(
              shape: const ContinuousRectangleBorder(),
              padding: const EdgeInsets.only(
                right: 8,
                left: 6,
                bottom: 13,
                top: 13,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.tituloTexto,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color:
                          isDarkMode ? AppColors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: isExpanded ? math.pi : 0,
                  child: SvgPicture.asset(
                    'assets/icons/arrow_up.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      isDarkMode ? AppColors.white : AppColors.primario300,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          height: isExpanded ? heightContent : 0,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                right: 0,
                left: 0,
                child: _ItemDescargableMobile(
                  key: _key,
                  textoContenido: widget.textoContenido,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ItemDescargableMobile extends ConsumerWidget {
  const _ItemDescargableMobile({super.key, required this.textoContenido});

  final String textoContenido;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Container(
      padding: const EdgeInsets.only(
        bottom: 20,
        right: 12,
        left: 12,
        top: 15,
      ),
      child: Text(
        textoContenido,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: isDarkMode ? AppColors.white : AppColors.primario300,
          height: 18 / 15,
          leadingDistribution: TextLeadingDistribution.even,
        ),
      ),
    );
  }
}
