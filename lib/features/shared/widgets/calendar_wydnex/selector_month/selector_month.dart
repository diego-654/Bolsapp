import './default_month_builder.dart';

import '../models/models.dart';
import 'package:flutter/material.dart';

class SelectorMonth extends StatefulWidget {
  final double width;
  final double height;
  final int year;
  final int month;
  final Color? backgroundColor;
  final EdgeInsets? headerPadding;

  const SelectorMonth({
    super.key,
    required this.width,
    required this.height,
    required this.year,
    required this.month,
    required this.backgroundColor,
    required this.onChangeMonth,
    required this.onChangeYear,
    required this.onChangeShowSelectorYear,
    required this.leftButtonIcon,
    required this.rightButtonIcon,
    required this.dividerBuilder,
    required this.header2Builder,
    required this.headerPadding,
    required this.monthBuilder,
  });

  final ButtonIconBuilder? leftButtonIcon;
  final ButtonIconBuilder? rightButtonIcon;
  final DividerBuilder? dividerBuilder;
  final Header2Builder? header2Builder;
  final MonthBuilder? monthBuilder;

  final void Function(int month) onChangeMonth;
  final void Function(int year) onChangeYear;
  final void Function(bool show, int year) onChangeShowSelectorYear;

  @override
  State<SelectorMonth> createState() => _SelectorMonthState();
}

class _SelectorMonthState extends State<SelectorMonth> {
  late int internalYear;
  late List<int> months;

  @override
  void initState() {
    super.initState();
    internalYear = widget.year;
    generateMonths();
  }

  void generateMonths() {
    months = List.generate(
      12,
      (index) => 1 + index,
    );
  }

  @override
  void didUpdateWidget(covariant SelectorMonth oldWidget) {
    if (widget.year != oldWidget.year) {
      setState(() {
        internalYear = widget.year;
      });
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      color: widget.backgroundColor ?? Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: widget.headerPadding,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                widget.leftButtonIcon == null
                    ? IconButton(
                        onPressed: () {
                          setState(() {
                            internalYear -= 1;
                          });
                        },
                        icon: Icon(Icons.chevron_left,
                            color: Theme.of(context).colorScheme.primary,
                            size: 40),
                      )
                    : GestureDetector(
                        onTap: () {
                          setState(() {
                            internalYear -= 1;
                          });
                        },
                        child: widget.leftButtonIcon!(),
                      ),
                widget.header2Builder == null
                    ? GestureDetector(
                        onTap: () {
                          widget.onChangeShowSelectorYear(true, internalYear);
                        },
                        child: Text(
                          internalYear.toString(),
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                      )
                    : GestureDetector(
                        onTap: () {
                          widget.onChangeShowSelectorYear(true, internalYear);
                        },
                        child: widget.header2Builder!(internalYear),
                      ),
                widget.rightButtonIcon == null
                    ? IconButton(
                        onPressed: () {
                          setState(() {
                            internalYear += 1;
                          });
                        },
                        icon: Icon(
                          Icons.chevron_right,
                          color: Theme.of(context).colorScheme.primary,
                          size: 40,
                        ),
                      )
                    : GestureDetector(
                        onTap: () {
                          setState(() {
                            internalYear += 1;
                          });
                        },
                        child: widget.rightButtonIcon!(),
                      ),
              ],
            ),
          ),
          widget.dividerBuilder != null
              ? widget.dividerBuilder!()
              : const Divider(),
          Expanded(
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Center(
                child: GridView.builder(
                  physics: const ClampingScrollPhysics(),
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    //TODO: HACER DINAMICO ESTA PROPIEDAD
                    childAspectRatio: 1.8,
                  ),
                  itemCount: months.length,
                  itemBuilder: (context, index) {
                    final int month = months[index];
                    final bool isSelected =
                        widget.month == month && internalYear == widget.year;

                    if (widget.monthBuilder != null) {
                      return Center(
                        child: GestureDetector(
                          onTap: () {
                            widget.onChangeMonth(month);
                            widget.onChangeYear(internalYear);
                          },
                          child: widget.monthBuilder!(
                            month,
                            isSelected,
                          ),
                        ),
                      );
                    }

                    return DefaultMonthBuilder(
                      month: month,
                      isSelected: isSelected,
                      onPress: () {
                        widget.onChangeMonth(month);
                        widget.onChangeYear(internalYear);
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
