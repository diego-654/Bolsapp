import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ContainerFormulario2 extends ConsumerWidget {
  const ContainerFormulario2({
    super.key,
    required this.child,
    this.height = 58,
    this.width = double.infinity,
    this.hasFocus = false,
    this.completed = false,
    this.padding,
    this.backgroundColor = Colors.transparent,
    this.backgroundColorDark = Colors.transparent,
    this.borderRadius = 10,
    this.constraints,
  });

  final Widget child;
  final double? height;
  final double? width;
  final bool hasFocus;
  final bool completed;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final Color? backgroundColorDark;
  final double? borderRadius;
  final BoxConstraints? constraints;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    return Container(
      padding: padding,
      height: height,
      width: width,
      constraints: constraints,
      decoration: BoxDecoration(
        color: isDarkMode ? backgroundColorDark : backgroundColor,
        border: Border.all(
          color: hasFocus
              ? AppColors.ctaC300
              : completed
                  ? isDarkMode
                      ? AppColors.white
                      : AppColors.primario300
                  : AppColors.primarioLight,
        ),
        borderRadius: BorderRadius.circular(borderRadius ?? 10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: child,
      ),
    );
  }
}
