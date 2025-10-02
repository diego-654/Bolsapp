import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';

class SnackBarWeb extends StatelessWidget {
  const SnackBarWeb({
    super.key,
    required this.message,
  });

  final String message;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: AppColors.estadoExito03,
        borderRadius: BorderRadius.all(
          Radius.circular(10),
        ),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/icons/check_circle.svg',
            height: 24,
            width: 24,
            colorFilter: const ColorFilter.mode(
              AppColors.primarioDark,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(
            width: 16,
          ),
          Text(
            message,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.primarioDark,
              height: 16.8 / 14,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
        ],
      ),
    );
  }
}
