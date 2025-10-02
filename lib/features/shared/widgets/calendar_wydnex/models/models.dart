import 'package:flutter/material.dart';

class DateRange {
  final DateTime rangeStart;
  final DateTime rangeEnd;

  DateRange({
    required this.rangeStart,
    required this.rangeEnd,
  });
}

typedef HeaderBuilder = Widget Function(int month, int year);
typedef Header2Builder = Widget Function(int year);
typedef Header3Builder = Widget Function(int yearStart, int yearEnd);

typedef WeekdayBuilder = Widget Function(int weekday, String weekdayName);
typedef DayBuilder = Widget? Function(
  DateTime day,
  bool isCurrentMonth,
  bool isPreviusMonth,
  bool isNextMonth,
  bool isToday,
  bool isSelectedDay,
  bool isInRange,
  bool isInitialDay,
  bool isFinalDay,
  bool isHovered,
  bool isDisabled,
);

typedef MonthBuilder = Widget? Function(
  int month,
  bool isSelected,
);

typedef YearBuilder = Widget? Function(
  int year,
  bool isSelected,
);

typedef DisabledDay = bool Function(
  DateTime day,
  bool isCurrentMonth,
  bool isPreviusMonth,
  bool isNextMonth,
  bool isToday,
  bool isSelectedDay,
  bool isInRange,
  bool isInitialDay,
  bool isFinalDay,
  bool isHovered,
);
typedef DividerBuilder = Widget Function();
typedef ButtonIconBuilder = Widget Function();
