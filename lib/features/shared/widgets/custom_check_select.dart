import 'package:flutter/material.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';

class CustomCheckSelect extends StatelessWidget {
  const CustomCheckSelect({super.key, required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? AppColors.estadoExito : AppColors.primarioLight,
          width: 1.5,
        ),
      ),
      child: isSelected
          ? Center(
              child: Container(
                alignment: Alignment.center,
                width: 15,
                height: 15,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.estadoExito,
                ),
              ),
            )
          : null,
    );
  }
}
