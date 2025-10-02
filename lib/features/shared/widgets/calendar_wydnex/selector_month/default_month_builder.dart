import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DefaultMonthBuilder extends StatelessWidget {
  const DefaultMonthBuilder({
    super.key,
    required this.month,
    required this.isSelected,
    required this.onPress,
  });

  final int month;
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
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          border: Border.all(
            color: colorBorder,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              blurRadius: 10,
              offset: const Offset(0, 10),
            )
          ],
        ),
        child: Center(
          child: Text(
            DateFormat('MMM', 'es').format(DateTime(2000, month)).toUpperCase(),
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
