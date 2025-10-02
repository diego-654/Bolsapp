import 'package:flutter/material.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';

class LightThemeCalendar extends StatelessWidget {
  const LightThemeCalendar({super.key, required this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: const ColorScheme.light(
          primary: AppColors.estadoExito, // header background color
          onPrimary: Colors.white, // header text color
          onSurface: Colors.black, // body text color
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.black, // button text color
          ),
        ),
      ),
      child: child!,
    );
  }
}
