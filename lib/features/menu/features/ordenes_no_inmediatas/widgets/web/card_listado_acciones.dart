import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardListadoAccionesWeb extends ConsumerWidget {
  const CardListadoAccionesWeb({
    super.key,
    required this.onPress,
  });

  final Function onPress;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.primariosDarkPri4 : Colors.transparent,
        border: Border(
          bottom: BorderSide(
            color: isDarkMode
                ? AppColors.primarioLight
                : AppColors.primariosLightPri5,
          ),
        ),
      ),
      child: TextButton(
        onPressed: () {
          onPress();
        },
        style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0),
        )),
        child: Row(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  'CREDIFA',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  '27',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  '13,500',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  '13,500',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
