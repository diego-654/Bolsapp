import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class SelectorMov extends ConsumerWidget {
  const SelectorMov(
      {super.key,
      required this.seleccionado,
      required this.option,
      required this.changeOption});

  final String seleccionado;
  final String option;
  final Function(String) changeOption;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return GestureDetector(
      onTap: () {
        changeOption(option);
      },
      child: Container(
        height: 35,
        padding: const EdgeInsets.only(left: 10, right: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: seleccionado == option
              ? isDarkMode
                  ? Colors.white
                  : AppColors.primario300
              : Colors.transparent,
          border: Border.all(
              color: seleccionado == option
                  ? Colors.transparent
                  : isDarkMode
                      ? Colors.white
                      : AppColors.primario300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          option,
          style: TextStyle(
            fontSize: 14,
            fontWeight:
                seleccionado == option ? FontWeight.w500 : FontWeight.w400,
            color: seleccionado == option
                ? isDarkMode
                    ? AppColors.primario300
                    : Colors.white
                : isDarkMode
                    ? Colors.white
                    : AppColors.primario300,
            height: 16.8 / 14,
            leadingDistribution: TextLeadingDistribution.even,
          ),
        ),
      ),
    );
  }
}
