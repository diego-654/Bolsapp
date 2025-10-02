import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/estado_cuenta/models/listar_meses_response.dart';
import 'package:sab_bolsapp/features/estado_cuenta/widgets/lista_mes_desplegable.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class SelectorMes extends ConsumerStatefulWidget {
  const SelectorMes({
    super.key,
    required this.dataMes,
    required this.dataMeses,
    required this.onChangedDataMes,
  });

  final DataMes? dataMes;
  final List<DataMes> dataMeses;
  final void Function(DataMes dataMes) onChangedDataMes;

  @override
  SelectorMesState createState() => SelectorMesState();
}

class SelectorMesState extends ConsumerState<SelectorMes> {
  var overlayController = OverlayPortalController();
  final link = LayerLink();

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
              child: ContainerFormulario2(
                hasFocus: overlayController.isShowing,
                completed: widget.dataMes != null,
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: widget.dataMes == null
                          ? const Text(
                              'Estado del mes',
                              style: TextStyle(
                                overflow: TextOverflow.ellipsis,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: AppColors.primarioLight,
                                height: 16 / 16,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                              ),
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Estado del mes',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.ctaC300,
                                    height: 14.4 / 12,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                                const SizedBox(
                                  height: 6,
                                ),
                                Text(
                                  '${widget.dataMes?.nameMonth ?? ''} del ${widget.dataMes?.year ?? ''}',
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
                    Icon(
                      Icons.keyboard_arrow_down,
                      size: 30,
                      color: widget.dataMes == null
                          ? AppColors.primarioLight
                          : isDarkMode
                              ? AppColors.white
                              : AppColors.primario300,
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
            offset: const Offset(0, 12),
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
                child: ListaMesDesplegable(
                  dataMeses: widget.dataMeses,
                  dataMes: widget.dataMes,
                  cambiarDataMes: (dataMes) {
                    widget.onChangedDataMes(dataMes);
                    setState(() {
                      overlayController.hide();
                    });
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
