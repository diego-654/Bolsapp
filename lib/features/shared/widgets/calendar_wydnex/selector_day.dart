import './default_day_builder.dart';
import './enums/enums.dart';
import 'models/models.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SelectorDay extends StatefulWidget {
  final Mode mode; //el modo del calendario
  final int year;
  final int month;
  final double width; //ancho de la pantalla, se adapta
  final double height; //altura de la pantalla, si es null se adapta
  final Color? backgroundColor; //color general de todo el widget
  final Color? secundaryColor; //color del texto del mes
  final int
      indiceDiaSemanaStart; // define el día de la semana que el calendario empezará
  final BorderRadius? borderInitialRange;
  final BorderRadius? borderFinalRange;
  final DateTime? singleSelectedDay;
  final List<DateTime> multipleSelectedDay;
  final DateRange? rangeDate;
  final List<DateRange> multiRangeDates;
  final bool showHeader;
  final EdgeInsets weekdayPadding;
  final EdgeInsets headerPadding;
  final EdgeInsets dayPadding;
  final DisabledDay? disabledDay;

  const SelectorDay({
    super.key,
    required this.mode,
    required this.year,
    required this.month,
    required this.width,
    required this.height,
    this.backgroundColor,
    this.secundaryColor,
    required this.indiceDiaSemanaStart,
    this.borderInitialRange,
    this.borderFinalRange,
    this.singleSelectedDay,
    required this.multipleSelectedDay,
    this.rangeDate,
    required this.multiRangeDates,
    required this.showHeader,
    required this.weekdayPadding,
    required this.headerPadding,
    required this.dayPadding,
    this.onChangeSelectedDay,
    this.onChangeMultipleSelectedDay,
    this.onChangeSelectedRange,
    this.onChangeMultiSelectedRange,
    required this.onChangeMonth,
    required this.onChangeYear,
    required this.onChangeShowSelectorMonth,
    this.headerBuilder,
    this.weekdayBuilder,
    this.dayBuilder,
    this.leftButtonIcon,
    this.rightButtonIcon,
    this.dividerBuilder,
    this.disabledDay,
  });

  final void Function(DateTime? singleSelectedDay)? onChangeSelectedDay;
  final void Function(List<DateTime> multipleSelectedDay)?
      onChangeMultipleSelectedDay;
  final void Function(DateRange? rangeDates)? onChangeSelectedRange;
  final void Function(List<DateRange> multiRangeDates)?
      onChangeMultiSelectedRange;
  final void Function(int month) onChangeMonth;
  final void Function(int year) onChangeYear;
  final void Function(bool show, int month) onChangeShowSelectorMonth;
  final HeaderBuilder? headerBuilder;
  final WeekdayBuilder? weekdayBuilder;
  final DayBuilder? dayBuilder;
  final ButtonIconBuilder? leftButtonIcon;
  final ButtonIconBuilder? rightButtonIcon;
  final DividerBuilder? dividerBuilder;

  @override
  State<SelectorDay> createState() => _SelectorDayState();
}

class _SelectorDayState extends State<SelectorDay> {
  late PageController _pageController;
  late int _itemCount;
  late DateTime _initialDate;
  DateRange? _currentRange;
  DateTime? _hoveredDay;

  @override
  void initState() {
    super.initState();
    initSelector();
  }

  void initSelector() {
    setState(() {
      _initialDate = DateTime(widget.year, widget.month);
      _itemCount = 1;
      _pageController = PageController(initialPage: 0);
    });
  }

  void _goToPage(
    bool isPreviusMonth,
    DateTime day,
    int indexPage,
    bool isNextMonth,
  ) {
    if (isPreviusMonth) {
      _handleDaySelection(day);
      _previusPage(indexPage);
    } else if (isNextMonth) {
      _handleDaySelection(day);
      _nextPage(indexPage);
    } else {
      _handleDaySelection(day);
    }
  }

  void _previusPage(int currentPage) {
    setState(() {
      if (currentPage == 0) {
        _initialDate = DateTime(_initialDate.year, _initialDate.month - 1);
      } else {
        _pageController.jumpToPage(currentPage - 1);
      }
    });
  }

  void _nextPage(int currentPage) {
    setState(() {
      if (currentPage == _itemCount - 1) {
        _itemCount += 1;
      }
      _pageController.jumpToPage(currentPage + 1);
    });
  }

  // Función para seleccionar un solo día
  void _selectSingleDay(DateTime day) {
    setState(() {
      if (widget.singleSelectedDay != null &&
          widget.singleSelectedDay!.year == day.year &&
          widget.singleSelectedDay!.month == day.month &&
          widget.singleSelectedDay!.day == day.day) {
        if (widget.onChangeSelectedDay != null) {
          widget.onChangeSelectedDay!(null);
        }
      } else {
        // De lo contrario, selecciona el día
        if (widget.onChangeSelectedDay != null) {
          widget.onChangeSelectedDay!(day);
        }
      }
    });
  }

  void _toggleMultipleDaysSelection(DateTime day) {
    List<DateTime> multipleSelectedDay = [...widget.multipleSelectedDay];
    setState(() {
      if (multipleSelectedDay.contains(day)) {
        multipleSelectedDay.remove(day);
      } else {
        multipleSelectedDay.add(day);
      }
      if (widget.onChangeMultipleSelectedDay != null) {
        widget.onChangeMultipleSelectedDay!(multipleSelectedDay);
      }
    });
  }

  void _selectRange(DateTime day) {
    setState(() {
      if (_currentRange == null) {
        _currentRange = DateRange(rangeStart: day, rangeEnd: day);
        widget.onChangeSelectedRange!(null);
      } else {
        if (day.isBefore(_currentRange!.rangeStart)) {
          _currentRange =
              DateRange(rangeStart: day, rangeEnd: _currentRange!.rangeStart);
        } else {
          _currentRange =
              DateRange(rangeStart: _currentRange!.rangeStart, rangeEnd: day);
        }

        if (_currentRange != null && widget.onChangeSelectedRange != null) {
          widget.onChangeSelectedRange!(_currentRange!);
          _currentRange = null;
        }
      }
    });
  }

  void _selectMultiRange(DateTime day) {
    List<DateRange> multiRangeDates = [...widget.multiRangeDates];
    setState(() {
      if (_currentRange == null) {
        _currentRange = DateRange(rangeStart: day, rangeEnd: day);
        _validateCurrentRange();
      } else {
        if (day.isBefore(_currentRange!.rangeStart)) {
          _currentRange =
              DateRange(rangeStart: day, rangeEnd: _currentRange!.rangeStart);
        } else {
          _currentRange =
              DateRange(rangeStart: _currentRange!.rangeStart, rangeEnd: day);
        }
        _validateCurrentRange();
        if (_currentRange != null &&
            widget.onChangeMultiSelectedRange != null) {
          widget.onChangeMultiSelectedRange!(
              [...multiRangeDates, _currentRange!]);
          _currentRange = null;
        }
      }
    });
  }

  void _validateCurrentRange() {
    List<DateRange> multiRangeDates = [...widget.multiRangeDates];
    if (_currentRange == null) return;
    setState(() {
      // verifica que el nuevo rango no pase por dentro
      // de los rangos anteriores
      for (var range in multiRangeDates) {
        if ((_currentRange!.rangeStart.isAfter(range.rangeStart) &&
                _currentRange!.rangeStart.isBefore(range.rangeEnd)) ||
            (_currentRange!.rangeEnd.isAfter(range.rangeStart) &&
                _currentRange!.rangeEnd.isBefore(range.rangeEnd))) {
          _currentRange = null;
          return;
        }
      }
      // verifica que el nuevo rango no pase por encima
      // de los rangos anteriores
      for (var range in multiRangeDates) {
        if (_currentRange!.rangeStart.isBefore(range.rangeStart) &&
            _currentRange!.rangeEnd.isAfter(range.rangeEnd)) {
          _currentRange = null;
          return;
        }
      }

      // verifica que el nuevo rango no sea igual
      // a los antiguos rangos ni que comience por
      // ningún extremo
      for (var range in multiRangeDates) {
        if (range.rangeStart == _currentRange!.rangeStart ||
            range.rangeEnd == _currentRange!.rangeEnd ||
            range.rangeStart == _currentRange!.rangeEnd ||
            range.rangeEnd == _currentRange!.rangeStart) {
          _currentRange = null;
          return;
        }
      }
    });
  }

  void _removeRangeByDay(DateTime day) {
    List<DateRange> multiRangeDates = [...widget.multiRangeDates];
    setState(() {
      List<DateRange> toRemove = [];
      for (var range in multiRangeDates) {
        if (day == range.rangeStart ||
            day == range.rangeEnd ||
            (day.isAfter(range.rangeStart) && day.isBefore(range.rangeEnd))) {
          toRemove.add(range);
        }
      }
      for (var range in toRemove) {
        multiRangeDates.remove(range);
      }
      if (widget.onChangeMultiSelectedRange != null) {
        widget.onChangeMultiSelectedRange!(multiRangeDates);
      }
    });
  }

  // Función para manejar la selección de días basada en el modo
  void _handleDaySelection(DateTime day) {
    setState(() {
      switch (widget.mode) {
        case Mode.single:
          _selectSingleDay(day);
          break;
        case Mode.multiple:
          _toggleMultipleDaysSelection(day);
          break;
        case Mode.range:
          _selectRange(day);
          break;
        case Mode.multirange:
          _selectMultiRange(day);
          break;
        default:
          // Puedes manejar un caso por defecto si es necesario
          break;
      }
    });
  }

  @override
  void didUpdateWidget(covariant SelectorDay oldWidget) {
    if (widget.month != oldWidget.month || widget.year != oldWidget.year) {
      initSelector();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final DateTime today = DateTime.now();
    return Container(
      width: widget.width,
      height: widget.height,
      constraints: const BoxConstraints(minHeight: 300, minWidth: 350),
      color: widget.backgroundColor ?? Colors.white,
      child: PageView.builder(
        physics: const NeverScrollableScrollPhysics(),
        controller: _pageController,
        itemCount: _itemCount, // Número de meses
        itemBuilder: (context, indexPage) {
          // cambia el mes dependiendo del la página actual
          final DateTime pageDate =
              DateTime(_initialDate.year, _initialDate.month + indexPage);

          // La variable daysInMonth almacena el número de días en el mes representado por monthDate.
          final int daysInMonth =
              DateUtils.getDaysInMonth(pageDate.year, pageDate.month);

          // La variable firstDayOfWeek almacena el día de la semana en que comienza el mes representado por monthDate.
          late int firstDayOfWeek;

          switch (widget.indiceDiaSemanaStart) {
            case 1:
              firstDayOfWeek =
                  DateTime(pageDate.year, pageDate.month, 1).weekday;
              break;
            case 2:
              firstDayOfWeek =
                  DateTime(pageDate.year, pageDate.month, 0).weekday;
              break;
            case 3:
              firstDayOfWeek =
                  DateTime(pageDate.year, pageDate.month, -1).weekday;
              break;
            case 4:
              firstDayOfWeek =
                  DateTime(pageDate.year, pageDate.month, -2).weekday;
              break;
            case 5:
              firstDayOfWeek =
                  DateTime(pageDate.year, pageDate.month, -3).weekday;
              break;
            case 6:
              firstDayOfWeek =
                  DateTime(pageDate.year, pageDate.month, -4).weekday;
              break;
            case 7:
              firstDayOfWeek =
                  DateTime(pageDate.year, pageDate.month, -5).weekday;
              break;
            default:
              firstDayOfWeek =
                  DateTime(pageDate.year, pageDate.month, 1).weekday;
              break;
          }

          int daysBefore = firstDayOfWeek -
              1; // Ajuste para que 'Lun' sea el primer día de la semana

          final DateTime lastMonthDate =
              DateTime(pageDate.year, pageDate.month, 0);

          final int lastMonthDays =
              DateUtils.getDaysInMonth(lastMonthDate.year, lastMonthDate.month);

          // Calcula el número total de celdas para incluir los días del siguiente mes
          final int totalGridCells = daysBefore + daysInMonth;

          final int totalCells = (totalGridCells % 7 == 0)
              ? totalGridCells
              : (totalGridCells + (7 - totalGridCells % 7));
          return SizedBox(
            width: widget.width,
            height: widget.height,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CalendarHeader(
                  customHeaderBuilder: widget.headerBuilder,
                  headerPadding: widget.headerPadding,
                  showHeaderButtons: true,
                  colorHeaderTitle: Theme.of(context).colorScheme.primary,
                  leftButtonIcon: widget.leftButtonIcon,
                  rightButtonIcon: widget.rightButtonIcon,
                  onLeftButtonPressed: () {
                    _previusPage(indexPage);
                  },
                  onRightButtonPressed: () {
                    _nextPage(indexPage);
                  },
                  onHeaderTitlePressed: () {
                    setState(() {
                      widget.onChangeShowSelectorMonth(true, pageDate.month);
                      widget.onChangeMonth(pageDate.month);
                      widget.onChangeYear(pageDate.year);
                    });
                  },
                  currentYear: pageDate.year,
                  currentMonth: pageDate.month,
                ),
                widget.dividerBuilder != null
                    ? widget.dividerBuilder!()
                    : const Divider(),
                WeekdayRow(
                  today: today,
                  weekdayPadding: widget.weekdayPadding,
                  weekDayTextColor: Theme.of(context).colorScheme.primary,
                  currentMonth: pageDate.month,
                  firstDayOfWeek: widget.indiceDiaSemanaStart >= 8
                      ? 1
                      : widget.indiceDiaSemanaStart <= 0
                          ? 1
                          : widget.indiceDiaSemanaStart,
                  customWeekdayBuilder: widget.weekdayBuilder,
                  localeDate: DateFormat('EE', 'es'),
                ),
                Expanded(
                  child: GridView.builder(
                    padding: widget.dayPadding,
                    physics: const ClampingScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7, // Días de la semana
                      //TODO: HACER DINAMICO ESTA PROPIEDAD
                      childAspectRatio: 1.3,
                    ),
                    itemCount: totalCells,
                    itemBuilder: (context, index) {
                      final bool isPreviusMonth = index < daysBefore;
                      final bool isNextMonth = index >= totalGridCells;
                      final bool isCurrentMonth =
                          !isPreviusMonth && !isNextMonth;
                      DateTime day = DateTime.now();
                      int dayNum = 0;
                      if (isPreviusMonth) {
                        dayNum = lastMonthDays - daysBefore + index + 1;
                        day =
                            DateTime(pageDate.year, pageDate.month - 1, dayNum);
                      } else if (isNextMonth) {
                        dayNum = index - totalGridCells + 1;
                        // Días del mes actual
                        day =
                            DateTime(pageDate.year, pageDate.month + 1, dayNum);
                      } else {
                        // Días del mes actual
                        dayNum = index - daysBefore + 1;
                        day = DateTime(pageDate.year, pageDate.month, dayNum);
                      }
                      // Compara si la fecha es hoy para cambiar el estilo
                      final bool isToday = today.year == day.year &&
                          today.month == day.month &&
                          today.day == day.day;
                      final bool isHovered = _hoveredDay?.year == day.year &&
                          _hoveredDay?.month == day.month &&
                          _hoveredDay?.day == day.day;

                      bool isSelectedDay = false;
                      bool isInRange = false;
                      bool isInitialDay = false;
                      bool isFinalDay = false;

                      if (widget.mode == Mode.single) {
                        //Verifica si el día está seleccionado
                        isSelectedDay = widget.singleSelectedDay == day;
                      }

                      if (widget.mode == Mode.multiple) {
                        //Verifica si el día está seleccionado
                        isSelectedDay =
                            widget.multipleSelectedDay.contains(day);
                      }

                      if (widget.mode == Mode.range) {
                        isSelectedDay = _currentRange != null &&
                            (_currentRange!.rangeStart == day ||
                                _currentRange!.rangeEnd == day);
                        // Verifica si este día está dentro del rango
                        isInRange = (widget.rangeDate != null &&
                            day.isAfter(widget.rangeDate!.rangeStart) &&
                            day.isBefore(widget.rangeDate!.rangeEnd));
                        isInitialDay = _currentRange == null &&
                            widget.rangeDate != null &&
                            (widget.rangeDate!.rangeStart == day);
                        isFinalDay = _currentRange == null &&
                            widget.rangeDate != null &&
                            (widget.rangeDate!.rangeEnd == day);
                      }

                      if (widget.mode == Mode.multirange) {
                        isSelectedDay = _currentRange != null &&
                            (_currentRange!.rangeStart == day ||
                                _currentRange!.rangeEnd == day);
                        isInRange = widget.multiRangeDates.any((range) =>
                            range.rangeStart.isBefore(day) &&
                            range.rangeEnd.isAfter(day));
                        isInitialDay = widget.multiRangeDates
                            .any((range) => range.rangeStart == day);
                        isFinalDay = widget.multiRangeDates
                            .any((range) => range.rangeEnd == day);
                      }

                      if (widget.dayBuilder != null) {
                        bool isDisabled = widget.disabledDay != null
                            ? widget.disabledDay!(
                                day,
                                isCurrentMonth,
                                isPreviusMonth,
                                isNextMonth,
                                isToday,
                                isSelectedDay,
                                isInRange,
                                isInitialDay,
                                isFinalDay,
                                isHovered,
                              )
                            : false;

                        Widget? builder = widget.dayBuilder!(
                          day,
                          isCurrentMonth,
                          isPreviusMonth,
                          isNextMonth,
                          isToday,
                          isSelectedDay,
                          isInRange,
                          isInitialDay,
                          isFinalDay,
                          isHovered,
                          isDisabled,
                        );

                        return Center(
                          child: GestureDetector(
                            onDoubleTap: () {
                              if (builder == null) return;
                              if (isDisabled) return;
                              if (widget.mode == Mode.multirange) {
                                _removeRangeByDay(day);
                              }
                            },
                            onTap: () {
                              if (builder == null) return;
                              if (isDisabled) return;
                              _goToPage(
                                isPreviusMonth,
                                day,
                                indexPage,
                                isNextMonth,
                              );
                            },
                            child: MouseRegion(
                              cursor: builder != null && !isDisabled
                                  ? SystemMouseCursors.click
                                  : MouseCursor.defer,
                              onEnter: (_) {
                                setState(() {
                                  _hoveredDay = day;
                                });
                              },
                              onExit: (_) {
                                setState(() {
                                  _hoveredDay = null;
                                });
                              },
                              child: builder,
                            ),
                          ),
                        );
                      }
                      if (isPreviusMonth) {
                        return GestureDetector(
                          onTap: () {
                            _handleDaySelection(day);
                            _previusPage(indexPage);
                          },
                          child: MouseRegion(
                            onEnter: (_) {
                              setState(() {
                                _hoveredDay = day;
                              });
                            },
                            onExit: (_) {
                              setState(() {
                                _hoveredDay = null;
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _hoveredDay == day
                                    ? Colors.grey.withOpacity(0.6)
                                    : Colors.transparent,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '$dayNum',
                                style: TextStyle(
                                  color: _hoveredDay == day
                                      ? Colors.white
                                      : Colors.grey,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        );
                      } else if (isNextMonth) {
                        return GestureDetector(
                          onTap: () {
                            _handleDaySelection(day);
                            _nextPage(indexPage);
                          },
                          child: MouseRegion(
                            onEnter: (_) {
                              setState(() {
                                _hoveredDay = day;
                              });
                            },
                            onExit: (_) {
                              setState(() {
                                _hoveredDay = null;
                              });
                            },
                            child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _hoveredDay == day
                                      ? Colors.grey.withOpacity(0.6)
                                      : Colors.transparent,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '${index - totalGridCells + 1}',
                                  style: TextStyle(
                                    color: _hoveredDay == day
                                        ? Colors.white
                                        : Colors.grey,
                                    fontSize: 16,
                                  ),
                                )),
                          ),
                        );
                      }

                      return GestureDetector(
                        onDoubleTap: () {
                          if (widget.mode == Mode.multirange) {
                            _removeRangeByDay(day);
                          }
                        },
                        onTap: () {
                          _handleDaySelection(day);
                          widget.onChangeMonth(pageDate.month);
                          widget.onChangeYear(pageDate.year);
                        },
                        child: MouseRegion(
                          onEnter: (_) {
                            setState(() {
                              _hoveredDay = day;
                            });
                          },
                          onExit: (_) {
                            setState(() {
                              _hoveredDay = null;
                            });
                          },
                          child: DefaultDayBuilder(
                            isSelectedDay: isSelectedDay,
                            isInRange: isInRange,
                            isInitialDay: isInitialDay,
                            isFinalDay: isFinalDay,
                            isToday: isToday,
                            isHovered: isHovered,
                            day: day,
                            isCurrentMonth: isCurrentMonth,
                            isPreviusMonth: isPreviusMonth,
                            isNextMonth: isNextMonth,
                            mode: widget.mode,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class CalendarHeader extends StatelessWidget {
  const CalendarHeader({
    super.key,
    this.customHeaderBuilder,
    this.headerPadding,
    this.leftButtonIcon,
    this.rightButtonIcon,
    required this.onLeftButtonPressed,
    required this.onRightButtonPressed,
    required this.onHeaderTitlePressed,
    required this.currentYear,
    required this.currentMonth,
    this.showHeaderTitle = true,
    this.showHeaderButtons = true,
    this.colorHeaderTitle,
  });

  final EdgeInsetsGeometry? headerPadding;
  final Color? colorHeaderTitle;
  final ButtonIconBuilder? leftButtonIcon;
  final ButtonIconBuilder? rightButtonIcon;
  final void Function() onLeftButtonPressed;
  final void Function() onRightButtonPressed;
  final void Function() onHeaderTitlePressed;
  final bool showHeaderTitle;
  final bool showHeaderButtons;
  final HeaderBuilder? customHeaderBuilder;
  final int currentYear;
  final int currentMonth;

  Widget _leftButton() {
    if (leftButtonIcon != null) {
      return GestureDetector(
          onTap: () {
            onLeftButtonPressed();
          },
          child: leftButtonIcon!());
    }

    return IconButton(
      onPressed: onLeftButtonPressed,
      icon: const Icon(Icons.arrow_back),
    );
  }

  Widget _rightButton() {
    if (rightButtonIcon != null) {
      return GestureDetector(
          onTap: () {
            onRightButtonPressed();
          },
          child: rightButtonIcon!());
    }

    return IconButton(
      onPressed: onRightButtonPressed,
      icon: const Icon(Icons.arrow_forward),
    );
  }

  Widget get _headerTouchable => TextButton(
        onPressed: showHeaderTitle ? onHeaderTitlePressed : null,
        child: Text(
          DateFormat('MMMM y', 'es')
              .format(DateTime(currentYear, currentMonth))
              .toUpperCase(),
          style: TextStyle(color: colorHeaderTitle),
        ),
      );

  Widget get _headerContainer {
    return customHeaderBuilder != null
        ? GestureDetector(
            onTap: showHeaderTitle
                ? () {
                    onHeaderTitlePressed();
                  }
                : null,
            child: customHeaderBuilder!(currentMonth, currentYear),
          )
        : _headerTouchable;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: headerPadding,
      child: Row(
        mainAxisAlignment: showHeaderButtons
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.center,
        children: [
          if (showHeaderButtons) _leftButton(),
          _headerContainer,
          if (showHeaderButtons) _rightButton(),
        ],
      ),
    );
  }
}

class WeekdayRow extends StatelessWidget {
  const WeekdayRow({
    super.key,
    required this.firstDayOfWeek,
    this.customWeekdayBuilder,
    this.weekdayPadding = EdgeInsets.zero,
    required this.localeDate,
    required this.today,
    required this.currentMonth,
    this.weekDayTextColor = Colors.black,
  });

  final WeekdayBuilder? customWeekdayBuilder;
  final EdgeInsets weekdayPadding;
  final Color weekDayTextColor;
  final DateFormat localeDate;
  final int firstDayOfWeek;
  final DateTime today;
  final int currentMonth;

  Widget _weekdayItem(int weekday, String weekDayName) {
    return customWeekdayBuilder != null
        ? customWeekdayBuilder!(weekday, weekDayName)
        : Center(
            child: Text(
              weekDayName,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: weekDayTextColor,
              ),
            ),
          );
  }

  List<Widget> _renderWeekDays() {
    List<Widget> list = [];

    /// because of number of days in a week is 7, so it would be easier to count it til 7.
    for (var i = firstDayOfWeek, count = 0;
        count < 7;
        i = (i + 1) % 7, count++) {
      String weekDay;
      weekDay = localeDate.format(DateTime.utc(2024, 1, i)).toUpperCase();

      list.add(_weekdayItem(count, weekDay));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: weekdayPadding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: _renderWeekDays(),
      ),
    );
  }
}
