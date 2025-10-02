import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CheckTable extends ConsumerWidget {
  const CheckTable({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;

  final void Function(bool value) onChanged;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: value ? AppColors.ctaC300 : Colors.transparent,
        borderRadius: BorderRadius.circular(5.5),
        border: Border.all(
          color: value
              ? Colors.transparent
              : (isDarkMode ? AppColors.white : AppColors.primario300),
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
                  width: 13.330,
                  height: 13.33,
                ),
              )
            : Container(),
      ),
    );
  }
}
