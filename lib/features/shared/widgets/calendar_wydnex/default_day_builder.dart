import './enums/enums.dart';
import 'package:flutter/material.dart';

class DefaultDayBuilder extends StatelessWidget {
  final bool isSelectedDay;
  final bool isInRange;
  final bool isInitialDay;
  final bool isFinalDay;
  final bool isToday;
  final bool isHovered;
  final DateTime day;
  final bool isCurrentMonth;
  final bool isPreviusMonth;
  final bool isNextMonth;
  final Mode mode;

  const DefaultDayBuilder({
    super.key,
    required this.isSelectedDay,
    required this.isInRange,
    required this.isInitialDay,
    required this.isFinalDay,
    required this.isToday,
    required this.isHovered,
    required this.day,
    required this.isCurrentMonth,
    required this.isPreviusMonth,
    required this.isNextMonth,
    required this.mode,
  });

  @override
  Widget build(BuildContext context) {
    BoxShape shape = BoxShape.circle;
    Color color = Colors.transparent;
    Color colorText = Theme.of(context).colorScheme.primary;
    BorderRadius? border;
    Color colorBorder = Colors.transparent;

    const borderInitialRange = BorderRadius.only(
      topLeft: Radius.circular(0),
      topRight: Radius.circular(0),
      bottomLeft: Radius.circular(50),
      bottomRight: Radius.circular(0),
    );
    const borderFinalRange = BorderRadius.only(
      topLeft: Radius.circular(0),
      topRight: Radius.circular(50),
      bottomLeft: Radius.circular(0),
      bottomRight: Radius.circular(0),
    );

    if (isToday) {
      colorBorder = Theme.of(context).colorScheme.primary;
    }

    if (mode == Mode.range || mode == Mode.multirange) {
      if (isSelectedDay) {
        shape = BoxShape.circle;
        colorText = Colors.white;
        color = Theme.of(context).colorScheme.primary;
        colorBorder = Colors.transparent;
      }

      if (isInRange) {
        shape = BoxShape.rectangle;
        color = Theme.of(context).colorScheme.primary.withOpacity(0.2);
        colorBorder = Colors.transparent;
      }

      if (isInitialDay) {
        border = borderInitialRange;
        shape = BoxShape.rectangle;
        color = Theme.of(context).colorScheme.primary;
        colorText = Colors.white;
        colorBorder = Colors.transparent;
      }

      if (isFinalDay) {
        shape = BoxShape.rectangle;
        border = borderFinalRange;
        colorText = Colors.white;
        color = Theme.of(context).colorScheme.primary;
        colorBorder = Colors.transparent;
      }
    }

    if (mode == Mode.multiple && mode == Mode.single) {
      if (isSelectedDay) {
        shape = BoxShape.circle;
        color = Theme.of(context).colorScheme.primary;
        colorText = Colors.white;
      }
    }

    if (isHovered) {
      color = Theme.of(context).colorScheme.primary.withOpacity(0.6);
    }
    return Container(
      decoration: BoxDecoration(
        shape: shape,
        borderRadius: border,
        color: color,
        border: Border.all(
          color: colorBorder,
          width: 2,
        ),
      ),
      child: Center(
        child: Text(
          day.day.toString(),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: colorText,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
