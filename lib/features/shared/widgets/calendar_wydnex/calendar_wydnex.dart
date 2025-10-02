import './enums/enums.dart';
import './models/models.dart';
import './selector_day.dart';
import 'selector_month/selector_month.dart';
import 'selector_year/selector_year.dart';
import 'package:flutter/material.dart';

class CalendarWydnex extends StatefulWidget {
  final Mode mode; //el modo del calendario
  final Selector selector;
  final int? initYear;
  final int? initMonth;
  final int? initDay;
  final double width; //ancho de la pantalla, se adapta
  final double height; //altura de la pantalla, si es null se adapta
  final Color? backgroundColor;
  final int
      indiceDiaSemanaStart; // define el día de la semana que el calendario empezará
  final DateTime? singleSelectedDay;
  final List<DateTime> multipleSelectedDay;
  final DateRange? rangeDate;
  final List<DateRange> multiRangeDates;
  final bool showHeader;
  final EdgeInsets weekdayPadding;
  final EdgeInsets headerPadding;
  final EdgeInsets dayPadding;

  const CalendarWydnex({
    super.key,
    this.mode = Mode.single,
    this.selector = Selector.all,
    this.initYear,
    this.initMonth,
    this.initDay,
    this.width = double.infinity,
    this.height = double.infinity,
    this.backgroundColor,
    this.leftButtonIcon,
    this.rightButtonIcon,
    this.dividerBuilder,
    this.indiceDiaSemanaStart = 1,
    this.singleSelectedDay,
    this.multipleSelectedDay = const [],
    this.rangeDate,
    this.multiRangeDates = const [],
    this.onChangeSelectedDay,
    this.onChangeSelectedRange,
    this.onChangeMultipleSelectedDay,
    this.onChangeMultiSelectedRange,
    this.onChangeMonth,
    this.onChangeYear,
    this.headerBuilder,
    this.header2Builder,
    this.header3Builder,
    this.weekdayBuilder,
    this.dayBuilder,
    this.showHeader = true,
    this.weekdayPadding = EdgeInsets.zero,
    this.headerPadding = EdgeInsets.zero,
    this.dayPadding = EdgeInsets.zero,
    this.disabledDay,
    this.monthBuilder,
    this.yearBuilder,
  });

  final void Function(DateTime? singleSelectedDay)? onChangeSelectedDay;
  final void Function(List<DateTime> multipleSelectedDay)?
      onChangeMultipleSelectedDay;
  final void Function(DateRange? rangeDate)? onChangeSelectedRange;
  final void Function(List<DateRange> multiRangeDates)?
      onChangeMultiSelectedRange;
  final void Function(int month)? onChangeMonth;
  final void Function(int year)? onChangeYear;
  final HeaderBuilder? headerBuilder;
  final Header2Builder? header2Builder;
  final Header3Builder? header3Builder;

  final WeekdayBuilder? weekdayBuilder;
  final DayBuilder? dayBuilder;
  final DisabledDay? disabledDay;
  final YearBuilder? yearBuilder;
  final MonthBuilder? monthBuilder;

  final ButtonIconBuilder? leftButtonIcon;
  final ButtonIconBuilder? rightButtonIcon;
  final DividerBuilder? dividerBuilder;

  @override
  CalendarWydnexState createState() => CalendarWydnexState();
}

class CalendarWydnexState extends State<CalendarWydnex> {
  late int currentYear;
  late int currentMonth;
  late int currentDay;
  bool showSelectorYear = false;
  bool showSelectorMonth = false;
  bool showSelectorDay = true;

  @override
  void initState() {
    super.initState();
    currentYear = widget.initYear ?? DateTime.now().year;
    currentMonth = widget.initMonth ?? DateTime.now().month;
    currentDay = widget.initDay ?? DateTime.now().day;
    showSelectorMonth = widget.selector == Selector.monthsYears;
    showSelectorYear = widget.selector == Selector.years;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant CalendarWydnex oldWidget) {
    if (oldWidget.singleSelectedDay != widget.singleSelectedDay &&
        widget.singleSelectedDay != null) {
      setState(() {
        currentDay = widget.singleSelectedDay!.day;
        currentMonth = widget.singleSelectedDay!.month;
        currentYear = widget.singleSelectedDay!.year;
      });
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (showSelectorDay && widget.selector == Selector.all)
          SelectorDay(
            width: widget.width,
            height: widget.height,
            mode: widget.mode,
            year: currentYear,
            month: currentMonth,
            leftButtonIcon: widget.leftButtonIcon,
            rightButtonIcon: widget.rightButtonIcon,
            dividerBuilder: widget.dividerBuilder,
            singleSelectedDay: widget.singleSelectedDay,
            multipleSelectedDay: widget.multipleSelectedDay,
            rangeDate: widget.rangeDate,
            multiRangeDates: widget.multiRangeDates,
            onChangeSelectedDay: widget.onChangeSelectedDay,
            onChangeMultipleSelectedDay: widget.onChangeMultipleSelectedDay,
            onChangeSelectedRange: widget.onChangeSelectedRange,
            onChangeMultiSelectedRange: widget.onChangeMultiSelectedRange,
            indiceDiaSemanaStart: widget.indiceDiaSemanaStart,
            showHeader: widget.showHeader,
            weekdayPadding: widget.weekdayPadding,
            headerPadding: widget.headerPadding,
            dayPadding: widget.dayPadding,
            headerBuilder: widget.headerBuilder,
            weekdayBuilder: widget.weekdayBuilder,
            backgroundColor: widget.backgroundColor,
            dayBuilder: widget.dayBuilder,
            onChangeYear: (year) {
              setState(() {
                currentYear = year;
              });
              if (widget.onChangeYear != null) {
                widget.onChangeYear!(year);
              }
            },
            onChangeMonth: (month) {
              setState(() {
                currentMonth = month;
              });
              if (widget.onChangeMonth != null) {
                widget.onChangeMonth!(month);
              }
            },
            onChangeShowSelectorMonth: (bool show, int month) {
              setState(() {
                showSelectorMonth = show;
                currentMonth = month;
              });
            },
            disabledDay: widget.disabledDay,
          ),
        if (showSelectorMonth)
          SelectorMonth(
            width: widget.width,
            height: widget.height,
            year: currentYear,
            month: currentMonth,
            leftButtonIcon: widget.leftButtonIcon,
            rightButtonIcon: widget.rightButtonIcon,
            dividerBuilder: widget.dividerBuilder,
            headerPadding: widget.headerPadding,
            backgroundColor: widget.backgroundColor,
            header2Builder: widget.header2Builder,
            monthBuilder: widget.monthBuilder,
            onChangeMonth: (month) {
              setState(() {
                currentMonth = month;
                showSelectorMonth = widget.selector == Selector.monthsYears;
                showSelectorDay = true;
              });
              if (widget.onChangeMonth != null) {
                widget.onChangeMonth!(month);
              }
            },
            onChangeYear: (year) {
              setState(() {
                currentYear = year;
              });
              if (widget.onChangeYear != null) {
                widget.onChangeYear!(year);
              }
            },
            onChangeShowSelectorYear: (bool show, int year) {
              setState(() {
                showSelectorYear = show;
                currentYear = year;
              });
            },
          ),
        if (showSelectorYear)
          SelectorYear(
            width: widget.width,
            height: widget.height,
            year: currentYear,
            leftButtonIcon: widget.leftButtonIcon,
            rightButtonIcon: widget.rightButtonIcon,
            dividerBuilder: widget.dividerBuilder,
            backgroundColor: widget.backgroundColor,
            header3Builder: widget.header3Builder,
            headerPadding: widget.headerPadding,
            yearBuilder: widget.yearBuilder,
            onChangeYear: (year) {
              setState(() {
                currentYear = year;
                showSelectorYear = widget.selector == Selector.years;
              });
              if (widget.onChangeYear != null &&
                  widget.selector == Selector.years) {
                widget.onChangeYear!(year);
              }
            },
          ),
      ],
    );
  }
}
