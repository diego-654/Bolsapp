import 'package:flutter/material.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';

class DarkThemeCalendar extends StatelessWidget {
  const DarkThemeCalendar({super.key, required this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: const ColorScheme.dark(
          primary: AppColors.ctaC300, // header background color
          onPrimary: Colors.white, // header text color
          onSurface: Colors.white, // body text color
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.white, // button text color
          ),
        ),
      ),
      child: child!,
    );
  }
}
