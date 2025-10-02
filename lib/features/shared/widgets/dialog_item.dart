import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class DialogItem extends ConsumerWidget {
  const DialogItem(
      {super.key,
      required this.item,
      required this.value,
      this.divisor = true,
      this.fontSizeValue = 15,
      this.colorTextValueLight = AppColors.primario300,
      this.colorTextValueDark = Colors.white});

  final String item;
  final String value;
  final bool divisor;
  final double fontSizeValue;
  final Color colorTextValueLight;
  final Color colorTextValueDark;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    return Column(
      children: [
        const SizedBox(
          height: 13,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                item,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 18 / 15,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
            Expanded(
              child: Text(
                value,
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: fontSizeValue,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? colorTextValueDark : colorTextValueLight,
                  height: 18 / 15,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 13,
        ),
        if (divisor)
          Container(
            height: 1,
            color: AppColors.primarioLight,
          ),
      ],
    );
  }
}
