import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/breakpoints.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class SelectorPhone extends ConsumerStatefulWidget {
  const SelectorPhone({super.key, this.width = 130, this.fontSize = 16});

  final double width;
  final double fontSize;

  @override
  SelectorPhoneState createState() => SelectorPhoneState();
}

class SelectorPhoneState extends ConsumerState<SelectorPhone> {
  var overlayController = OverlayPortalController();
  final link = LayerLink();

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final currentWidth = MediaQuery.of(context).size.width;

    return CompositedTransformTarget(
      link: link,
      child: OverlayPortal(
        controller: overlayController,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: TapRegion(
            onTapInside: (event) {
              setState(() {
                overlayController.toggle();
              });
            },
            child: ContainerFormulario2(
              hasFocus: overlayController.isShowing,
              completed: false,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              width: widget.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Expanded(
                    child: Text(
                      '+51(PE)',
                      style: TextStyle(
                        overflow: TextOverflow.ellipsis,
                        fontSize: widget.fontSize,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: widget.fontSize / widget.fontSize,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  SvgPicture.asset(
                    'assets/icons/arrow_down.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      isDarkMode ? AppColors.white : AppColors.primario300,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        overlayChildBuilder: (BuildContext context) {
          return CompositedTransformFollower(
            link: link,
            targetAnchor: Alignment.bottomLeft,
            offset: currentWidth > Breakpoints.mobile
                ? const Offset(0, 15)
                : const Offset(0, 13),
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: TapRegion(
                onTapOutside: (event) {
                  Future.microtask(() {
                    if (overlayController.isShowing) {
                      setState(() {
                        overlayController.hide();
                      });
                    }
                  });
                },
                child: const Text(''),
              ),
            ),
          );
        },
      ),
    );
  }
}
