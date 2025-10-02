import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CustomButton extends ConsumerWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.width = double.infinity,
    required this.height,
    this.radius = 6,
    required this.onTap,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w600,
    this.isEnabled = true,
    this.icon,
  });

  final String text;
  final double width;
  final double height;
  final double radius;
  final VoidCallback onTap;
  final double fontSize;
  final FontWeight fontWeight;
  final bool isEnabled;
  final String? icon;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: isEnabled
              ? AppColors.green1
              : isDarkMode
                  ? AppColors.green18
                  : AppColors.green16,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: SvgPicture.asset(
                  icon!,
                  width: 28,
                  height: 28,
                  colorFilter: ColorFilter.mode(
                    isEnabled
                        ? AppColors.greenBackground2
                        : isDarkMode
                            ? AppColors.greenBackground2
                            : AppColors.green17,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            Flexible(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: fontWeight,
                  fontFamily: 'Inter',
                  color: isEnabled
                      ? AppColors.greenBackground2
                      : isDarkMode
                          ? AppColors.greenBackground2
                          : AppColors.green17,
                  height: (fontSize + 2) / fontSize,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
                maxLines: 2,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
