import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class FiltroHorizontal extends ConsumerWidget {
  const FiltroHorizontal({
    super.key,
    required this.seleccionado,
    required this.label,
    required this.onPress,
  });

  final bool seleccionado;
  final String label;
  final Function() onPress;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Container(
      height: 35,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: seleccionado
            ? isDarkMode
                ? Colors.white
                : AppColors.primario300
            : Colors.transparent,
        border: Border.all(
          color: seleccionado
              ? Colors.transparent
              : isDarkMode
                  ? Colors.white
                  : AppColors.primario300,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextButton(
        onPressed: () {
          onPress();
        },
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.only(left: 10, right: 10),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: seleccionado ? FontWeight.w500 : FontWeight.w400,
            color: seleccionado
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
