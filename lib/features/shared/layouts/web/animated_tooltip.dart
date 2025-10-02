import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/services/tooltip_service.dart';

class TooltipArrowPainter extends CustomPainter {
  final Size size;
  final Color color;
  final bool isInverted;

  TooltipArrowPainter({
    required this.size,
    required this.color,
    required this.isInverted,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();

    if (isInverted) {
      path.moveTo(0.0, size.height);
      path.lineTo(size.width / 2, 0.0);
      path.lineTo(size.width, size.height);
    } else {
      path.moveTo(0.0, 0.0);
      path.lineTo(size.width / 2, size.height);
      path.lineTo(size.width, 0.0);
    }

    path.close();

    canvas.drawShadow(path, Colors.black, 4.0, false);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class TooltipArrow extends StatelessWidget {
  final Size size;
  final Color color;
  final bool isInverted;

  const TooltipArrow({
    super.key,
    this.size = const Size(16.0, 16.0),
    this.color = Colors.white,
    this.isInverted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(-size.width / 2, 0.0),
      child: CustomPaint(
        size: size,
        painter: TooltipArrowPainter(
          size: size,
          color: color,
          isInverted: isInverted,
        ),
      ),
    );
  }
}

// A tooltip with text, action buttons, and an arrow pointing to the target.
class AnimatedTooltip extends ConsumerStatefulWidget {
  final Widget content;

  final Duration? delay;
  final ThemeData? theme;
  final Widget? child;

  const AnimatedTooltip({
    super.key,
    required this.content,
    this.theme,
    this.delay,
    this.child,
  }) : assert(child != null);

  @override
  AnimatedTooltipState createState() => AnimatedTooltipState();
}

class AnimatedTooltipState extends ConsumerState<AnimatedTooltip>
    with SingleTickerProviderStateMixin {
  late double? _tooltipTop;
  late double? _tooltipBottom;
  late Alignment _tooltipAlignment;
  late Alignment _transitionAlignment;
  late Alignment _arrowAlignment;
  bool _isInverted = false;
  Timer? _delayTimer;

  final _arrowSize = const Size(16.0, 16.0);
  final _tooltipMinimumHeight = 140;

  final _overlayController = OverlayPortalController();
  late final AnimationController _animationController = AnimationController(
    duration: const Duration(milliseconds: 200),
    vsync: this,
  );
  late final Animation<double> _scaleAnimation = CurvedAnimation(
    parent: _animationController,
    curve: Curves.easeOutBack,
  );

  void _toggle() {
    _delayTimer?.cancel();
    _animationController.stop();
    if (_overlayController.isShowing) {
      _animationController.reverse().then((_) {
        _overlayController.hide();
      });
    } else {
      _updatePosition();
      _overlayController.show();
      _animationController.forward();
    }
  }

  void _updatePosition() {
    Size contextSize = MediaQuery.of(context).size;
    final BuildContext targetContext = context;
    final targetRenderBox = targetContext.findRenderObject() as RenderBox;
    final targetOffset = targetRenderBox.localToGlobal(Offset.zero);
    final targetSize = targetRenderBox.size;
    // Try to position the tooltip above the target,
    // otherwise try to position it below or in the center of the target.
    final tooltipFitsAboveTarget = targetOffset.dy - _tooltipMinimumHeight >= 0;
    final tooltipFitsBelowTarget =
        targetOffset.dy + targetSize.height + _tooltipMinimumHeight <=
            contextSize.height;
    _tooltipTop = tooltipFitsAboveTarget
        ? null
        : tooltipFitsBelowTarget
            ? targetOffset.dy + targetSize.height
            : null;
    _tooltipBottom = tooltipFitsAboveTarget
        ? contextSize.height - targetOffset.dy
        : tooltipFitsBelowTarget
            ? null
            : targetOffset.dy + targetSize.height / 2;
    // If the tooltip is below the target, invert the arrow.
    _isInverted = _tooltipTop != null;
    // Align the tooltip horizontally relative to the target.
    _tooltipAlignment = Alignment(
      (targetOffset.dx) / (contextSize.width - targetSize.width) * 2 - 1.0,
      _isInverted ? 1.0 : -1.0,
    );
    // Make the tooltip appear from the target.
    _transitionAlignment = Alignment(
      (targetOffset.dx + targetSize.width / 2) / contextSize.width * 2 - 1.0,
      _isInverted ? -1.0 : 1.0,
    );
    // Center the arrow horizontally on the target.
    _arrowAlignment = Alignment(
      (targetOffset.dx + targetSize.width / 2) /
              (contextSize.width - _arrowSize.width) *
              2 -
          1.0,
      _isInverted ? 1.0 : -1.0,
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        TooltipService().getTooltip().then((value) => {
              if (value)
                {_toggle(), TooltipService().setTooltip(tooltip: false)},
            });

        // If the tooltip is delayed, start a timer to show it.
        if (widget.delay != null) {
          _delayTimer = Timer(widget.delay!, _toggle);
        }
      }
    });
  }

  @override
  void dispose() {
    if (mounted) {
      _delayTimer?.cancel();
      _animationController.dispose();
      super.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    // If no theme is provided,
    // use the opposite brightness of the current theme to make the tooltip stand out.
    final theme = widget.theme ??
        ThemeData(
          useMaterial3: true,
          brightness: Theme.of(context).brightness == Brightness.light
              ? Brightness.dark
              : Brightness.light,
        );
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return OverlayPortal.targetsRootOverlay(
      controller: _overlayController,
      child: widget.child,
      overlayChildBuilder: (context) {
        return Stack(
          children: [
            GestureDetector(
              onTap: _toggle, // Cierra el tooltip al tocar el fondo oscuro
              child: Container(
                color: Colors.black.withOpacity(0.5), // Opacidad del 50%
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
              ),
            ),
            Positioned(
                top: _tooltipTop! - 50,
                bottom: _tooltipBottom,
                left: 550,
                child: Container(
                  height: 50,
                  width: 346,
                  color:
                      isDarkMode ? AppColors.backgroundDark : AppColors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Estados de cuenta',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: isDarkMode
                              ? AppColors.plomo9
                              : AppColors.secundariosSec09,
                          height: 1.2,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(
                        width: 100,
                      ),
                      Text(
                        'Pólizas',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: isDarkMode
                              ? AppColors.plomo9
                              : AppColors.secundariosSec09,
                          height: 1.2,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                )),
            Positioned(
              top: _tooltipTop,
              bottom: _tooltipBottom,
              // Provide a transition alignment to make the tooltip appear from the target.
              child: ScaleTransition(
                alignment: _transitionAlignment,
                scale: _scaleAnimation,
                // TapRegion allows the tooltip to be dismissed by tapping outside of it.
                child: TapRegion(
                  onTapOutside: (PointerDownEvent event) {
                    _toggle();
                  },
                  // If no theme is provided, a theme with inverted brightness is used.
                  child: Theme(
                    data: theme,
                    // Don't allow the tooltip to get wider than the screen.
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_isInverted)
                            Align(
                              alignment: _arrowAlignment,
                              child: TooltipArrow(
                                size: _arrowSize,
                                isInverted: true,
                                color: isDarkMode
                                    ? AppColors.primariosDarkPri3
                                    : AppColors.casiBlanco2,
                              ),
                            ),
                          Align(
                            alignment: _tooltipAlignment,
                            child: IntrinsicWidth(
                              child: Material(
                                elevation: 4.0,
                                color: isDarkMode
                                    ? AppColors.primariosDarkPri3
                                    : AppColors.casiBlanco2,
                                borderRadius: BorderRadius.circular(20.0),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      widget.content,
                                      const SizedBox(height: 16.0),
                                      GestureDetector(
                                        onTap: () {
                                          _toggle();
                                        },
                                        child: SvgPicture.asset(
                                            'assets/icons/x_circle_fondos.svg',
                                            width: 24,
                                            height: 24,
                                            colorFilter: ColorFilter.mode(
                                                isDarkMode
                                                    ? AppColors.white
                                                    : AppColors.primario300,
                                                BlendMode.srcIn)),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if (!_isInverted)
                            Align(
                              alignment: _arrowAlignment,
                              child: TooltipArrow(
                                size: _arrowSize,
                                isInverted: false,
                                color: isDarkMode
                                    ? AppColors.primariosDarkPri3
                                    : AppColors.casiBlanco2,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
