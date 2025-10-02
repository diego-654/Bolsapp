import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

class SnackbarService {
  static void showSnackbar({
    required BuildContext context,
    required String message,
    SnackbarType type = SnackbarType.info,
    Duration duration = const Duration(milliseconds: 5000),
  }) {
    if (type == SnackbarType.info) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w400,
          ),
        ),
        backgroundColor: Colors.black54,
        duration: duration,
      ));
    } else {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Container(
          width: 366,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                'assets/icons/heart-icon.svg',
                width: 24,
                height: 24,
                colorFilter: const ColorFilter.mode(
                  AppColors.greenBackground2,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 13),
              Flexible(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: AppColors.greenBackground2,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 16 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ],
          ),
        ),
        backgroundColor: AppColors.green14,
        duration: duration,
        behavior:
            type == SnackbarType.cambipoint ? SnackBarBehavior.floating : null,
        margin: type == SnackbarType.cambipoint
            ? EdgeInsets.only(
                bottom: MediaQuery.of(context).size.height - 150,
                left: 24,
                right: 24,
              )
            : null,
        shape: type == SnackbarType.cambipoint
            ? RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              )
            : null,
      ));
    }
  }
}
