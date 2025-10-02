import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';

class AppTheme {
  static ThemeData getTheme(bool isDarkMode) {
    return ThemeData(
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Color(0xffA1ACBA),
      ),
      colorScheme: ColorScheme.fromSwatch(
        accentColor: Colors.black12,
        backgroundColor: Colors.white,
      ),
      useMaterial3: true,
      fontFamily: kIsWeb
          ? defaultTargetPlatform == TargetPlatform.iOS
              ? 'Gotham3'
              : 'Gotham'
          : Platform.isIOS
              ? 'Gotham3'
              : 'Gotham',
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: Colors.black12,
        ),
      ),
      scaffoldBackgroundColor:
          isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
      pageTransitionsTheme: PageTransitionsTheme(
        builders: kIsWeb
            ? {
                for (final platform in TargetPlatform.values)
                  platform: const WebTransitionBuilder(),
              }
            : {
                TargetPlatform.macOS: const CupertinoPageTransitionsBuilder(),
                TargetPlatform.android: const ZoomPageTransitionsBuilder(),
                TargetPlatform.iOS: const CupertinoPageTransitionsBuilder(),
              },
      ),
    );
  }
}

class WebTransitionBuilder extends PageTransitionsBuilder {
  const WebTransitionBuilder();
  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    var fadeTween = Tween(begin: 0.9, end: 1.0);
    var fadeAnimation = animation.drive(fadeTween);

    return FadeTransition(
      opacity: fadeAnimation,
      child: child,
    );
  }
}
