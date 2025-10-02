import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/models/tipo_documentos_response.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/external/login/widgets/tipo_documento_desplegable.dart';
import 'package:sab_bolsapp/features/shared/constants/constants.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class SelectorTipoDocumento extends ConsumerStatefulWidget {
  const SelectorTipoDocumento({
    super.key,
    required this.tipoDocumento,
    required this.tiposDocumentos,
    required this.onChangedTipoDocumento,
    this.readOnly = false,
  });

  final TipoDocumento? tipoDocumento;
  final List<TipoDocumento> tiposDocumentos;
  final void Function(TipoDocumento tipoDocumento) onChangedTipoDocumento;
  final bool readOnly;

  @override
  SelectorTipoDocumentoState createState() => SelectorTipoDocumentoState();
}

class SelectorTipoDocumentoState extends ConsumerState<SelectorTipoDocumento> {
  var overlayController = OverlayPortalController();
  final link = LayerLink();
  GlobalKey key = GlobalKey();
  double heightSelector = 58;
  Offset offsetDesplegable = const Offset(0, 12);

  double get heightDesplegable {
    if (widget.tiposDocumentos.isEmpty) {
      return heightItemDesplegable;
    }
    double height = widget.tiposDocumentos.length * heightItemDesplegable;

    if (height > maxHeightDesplegable) {
      height = maxHeightDesplegable;
    }
    return height;
  }

  @override
  Widget build(BuildContext context) {
    final MediaQueryData screen = MediaQuery.of(context);
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final completed = widget.tipoDocumento != null;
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
                if (widget.readOnly) return;
                setState(() {
                  overlayController.toggle();
                });
              },
              child: ContainerFormulario2(
                hasFocus: overlayController.isShowing,
                completed: completed,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                height: heightSelector,
                width: 115,
                child: Container(
                  key: key,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          widget.tipoDocumento?.descripcion ?? 'DNI',
                          style: TextStyle(
                            overflow: TextOverflow.ellipsis,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? completed
                                    ? AppColors.white
                                    : AppColors.primarioLight
                                : completed
                                    ? AppColors.primario300
                                    : AppColors.primarioLight,
                            height: 16 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                      SvgPicture.asset(
                        'assets/icons/arrow_down.svg',
                        width: 24,
                        height: 24,
                        colorFilter: ColorFilter.mode(
                          isDarkMode
                              ? completed
                                  ? AppColors.white
                                  : AppColors.primarioLight
                              : completed
                                  ? AppColors.primario300
                                  : AppColors.primarioLight,
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        overlayChildBuilder: (BuildContext context) {
          Offset offset = offsetDesplegable;
          if (key.currentContext != null) {
            RenderBox box = key.currentContext!.findRenderObject() as RenderBox;
            Offset position = box.localToGlobal(Offset.zero);
            double y = position.dy;
            double distanciaBottom =
                screen.size.height - screen.padding.bottom - y - heightSelector;

            if (heightDesplegable + offset.dy > distanciaBottom) {
              offset = Offset(
                  0, distanciaBottom - heightDesplegable - offset.dy - 20);
            }
          }
          return CompositedTransformFollower(
            link: link,
            targetAnchor: Alignment.bottomLeft,
            offset: offset,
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
                child: TiposDocumentosDesplegable(
                  tiposDocumentos: widget.tiposDocumentos,
                  tipoDocumento: widget.tipoDocumento,
                  cambiarTipoDocumento: (tipoDocumento) {
                    widget.onChangedTipoDocumento(tipoDocumento);
                    setState(() {
                      overlayController.hide();
                    });
                  },
                  height: heightDesplegable,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
