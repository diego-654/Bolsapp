import 'package:flutter/material.dart';

class DefaultYearBuilder extends StatelessWidget {
  const DefaultYearBuilder({
    super.key,
    required this.year,
    required this.isSelected,
    required this.onPress,
  });
  final int year;
  final bool isSelected;
  final void Function() onPress;

  @override
  Widget build(BuildContext context) {
    Color colorBackground =
        (Theme.of(context).colorScheme.primary).withOpacity(0.6);

    Color colorBorder = (Theme.of(context).colorScheme.primary);

    Color colorText = (Theme.of(context).colorScheme.primary);

    if (isSelected) {
      colorBackground = Colors.white;
    } else {
      colorBorder = Colors.white;
      colorText = Colors.white;
    }

    return GestureDetector(
      onTap: () {
        onPress();
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          color: colorBackground,
          border: Border.all(
            color: colorBorder,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            year.toString(),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: colorText,
            ),
          ),
        ),
      ),
    );
  }
}
