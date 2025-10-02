import 'package:intl/intl.dart';

class NumberFormatter {
  static String format(double? numero) {
    if (numero == null) {
      return '';
    }
    NumberFormat formatter = NumberFormat('#,###.###');

    double truncated = (numero * 1000).floor() / 1000.0;
    if (truncated == truncated.toInt()) {
      return '${formatter.format(truncated)}.00';
    }

    return formatter.format(truncated);
  }

  static String formatString(String? numeroString) {
    if (numeroString == null || numeroString.isEmpty) {
      return '';
    }

    try {
      double numero = double.parse(numeroString);
      NumberFormat formatter = NumberFormat('#,###.##');

      double truncated = (numero * 1000).floor() / 1000.0;
      if (truncated == truncated.toInt()) {
        return '${formatter.format(truncated)}.00';
      }

      return formatter.format(truncated);
    } catch (e) {
      return '';
    }
  }
}
