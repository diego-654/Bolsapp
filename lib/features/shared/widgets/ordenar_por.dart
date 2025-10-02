import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/models/encabezado.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class OrdenarPor<T> extends ConsumerStatefulWidget {
  const OrdenarPor({
    super.key,
    required this.encabezado,
    required this.encabezados,
    required this.changeEncabezado,
  });

  final Encabezado<T>? encabezado;
  final List<Encabezado<T>> encabezados;
  final void Function(Encabezado<T> encabezado) changeEncabezado;

  @override
  OrdenarPorState createState() => OrdenarPorState<T>();
}

class OrdenarPorState<T> extends ConsumerState<OrdenarPor<T>> {
  OverlayPortalController overlayController = OverlayPortalController();
  final link = LayerLink();
  double widthDesplegable = 300;
  double heightDesplegable = 300;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return CompositedTransformTarget(
      link: link,
      child: OverlayPortal(
        controller: overlayController,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: IgnorePointer(
            ignoring: overlayController.isShowing,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  overlayController.toggle();
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.secundariosSec03,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                width: 176,
                height: 41,
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/sorting_arrows.svg',
                      height: 20,
                      width: 20,
                      colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.secundariosSec03
                            : AppColors.secundariosSec03,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    Text(
                      'Ordenar por',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 16.8 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const Spacer(),
                    SvgPicture.asset(
                      'assets/icons/arrow_down.svg',
                      height: 24,
                      width: 24,
                      colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.secundariosSec03
                            : AppColors.secundariosSec03,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        overlayChildBuilder: (BuildContext context) {
          return CompositedTransformFollower(
            link: link,
            targetAnchor: Alignment.bottomLeft,
            offset: Offset(176 - widthDesplegable, 12),
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: TapRegion(
                onTapOutside: (event) {
                  if (overlayController.isShowing) {
                    setState(() {
                      overlayController.hide();
                    });
                  }
                },
                child: ContainerFormulario2(
                  hasFocus: true,
                  height: heightDesplegable,
                  width: widthDesplegable,
                  backgroundColor: Colors.white,
                  backgroundColorDark: AppColors.cardDark,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: ListView.separated(
                      itemCount: widget.encabezados.length,
                      separatorBuilder: (context, index) {
                        return Container(
                          height: 1,
                          color: AppColors.plomo9,
                        );
                      },
                      itemBuilder: (context, index) {
                        final Encabezado<T> encabezado =
                            widget.encabezados[index];
                        final bool isSelected =
                            encabezado.label == widget.encabezado?.label;

                        return Container(
                          height: 54,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? isDarkMode
                                    ? AppColors.primariosDarkPri4
                                    : AppColors.ctaC50
                                : Colors.transparent,
                          ),
                          child: TextButton(
                            onPressed: () {
                              widget.changeEncabezado(encabezado);
                              setState(() {
                                overlayController.hide();
                              });
                            },
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 20,
                              ),
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.zero,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  encabezado.label,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.primario300,
                                    height: 16 / 16,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
