import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CustomCheck extends ConsumerWidget {
  const CustomCheck({
    super.key,
    this.size = 28,
    required this.value,
    required this.onChanged,
    this.borderLight = AppColors.primarioLight,
  });

  final double size;
  final bool value;
  final Color borderLight;

  final void Function(bool value) onChanged;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: value ? AppColors.estadoExito : Colors.transparent,
        borderRadius: BorderRadius.circular(5.5),
        border: Border.all(
          color: value
              ? Colors.transparent
              : (isDarkMode ? AppColors.white : borderLight),
        ),
      ),
      child: TextButton(
        onPressed: () {
          onChanged(!value);
        },
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5.5),
          ),
        ),
        child: value
            ? Center(
                child: SvgPicture.asset(
                  'assets/icons/check.svg',
                ),
              )
            : Container(),
      ),
    );
  }
}
