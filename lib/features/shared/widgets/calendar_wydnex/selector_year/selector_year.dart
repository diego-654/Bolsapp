import './default_year_builder.dart';
import '../models/models.dart';
import 'package:flutter/material.dart';

class SelectorYear extends StatefulWidget {
  final double width;
  final double height;
  final int year;
  final Color? backgroundColor;
  final EdgeInsets? headerPadding;

  const SelectorYear({
    super.key,
    required this.width,
    required this.height,
    required this.year,
    required this.backgroundColor,
    required this.onChangeYear,
    required this.leftButtonIcon,
    required this.rightButtonIcon,
    required this.dividerBuilder,
    required this.header3Builder,
    required this.headerPadding,
    required this.yearBuilder,
  });
  final void Function(int year) onChangeYear;
  final ButtonIconBuilder? leftButtonIcon;
  final ButtonIconBuilder? rightButtonIcon;
  final DividerBuilder? dividerBuilder;
  final Header3Builder? header3Builder;
  final YearBuilder? yearBuilder;

  @override
  State<SelectorYear> createState() => _SelectorYearState();
}

class _SelectorYearState extends State<SelectorYear> {
  late PageController pageController;
  late List<List<int>> yearsPage;

  @override
  void initState() {
    super.initState();
    yearsPage = [];
    pageController = PageController(initialPage: 0);
    generateYears();
  }

  void generateYears() {
    yearsPage = [
      List.generate(
        12,
        (index) => widget.year - 7 + index,
      ),
    ];
  }

  void previusPage(int currentPage) {
    setState(() {
      if (currentPage == 0) {
        List<int> newYears = List.generate(
          12,
          (index) => (yearsPage[currentPage].first - 12) + index,
        );
        yearsPage.insert(0, newYears);
      } else {
        pageController.jumpToPage(currentPage - 1);
      }
    });
  }

  void nextPage(int currentPage) {
    setState(() {
      if (currentPage == yearsPage.length - 1) {
        List<int> newYears = List.generate(
          12,
          (index) => yearsPage[currentPage].last + 1 + index,
        );
        yearsPage.add(newYears);
      }
      pageController.jumpToPage(currentPage + 1);
    });
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      color: widget.backgroundColor ?? Colors.white,
      child: PageView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        controller: pageController,
        itemCount: yearsPage.length, // Número de meses
        itemBuilder: (context, index) {
          final List<int> years = yearsPage[index];
          return Column(
            children: [
              Container(
                padding: widget.headerPadding,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    widget.leftButtonIcon == null
                        ? IconButton(
                            onPressed: () {
                              previusPage(index);
                            },
                            icon: Icon(
                              Icons.chevron_left,
                              color: Theme.of(context).colorScheme.primary,
                              size: 40,
                            ),
                          )
                        : GestureDetector(
                            onTap: () {
                              previusPage(index);
                            },
                            child: widget.leftButtonIcon!(),
                          ),
                    widget.header3Builder == null
                        ? Text(
                            '${yearsPage[index].first} - ${yearsPage[index].last}',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : widget.header3Builder!(
                            yearsPage[index].first,
                            yearsPage[index].last,
                          ),
                    widget.rightButtonIcon == null
                        ? IconButton(
                            onPressed: () {
                              nextPage(index);
                            },
                            icon: Icon(
                              Icons.chevron_right,
                              color: Theme.of(context).colorScheme.primary,
                              size: 40,
                            ),
                          )
                        : GestureDetector(
                            onTap: () {
                              nextPage(index);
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
                child: GridView.builder(
                  physics: const ClampingScrollPhysics(),
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    //TODO: HACER DINAMICO ESTA PROPIEDAD
                    childAspectRatio: 2,
                  ),
                  itemCount: years.length,
                  itemBuilder: (context, index) {
                    final int year = years[index];
                    final bool isSelected = widget.year == year;

                    if (widget.yearBuilder != null) {
                      return GestureDetector(
                        onTap: () {
                          widget.onChangeYear(year);
                        },
                        child: widget.yearBuilder!(
                          year,
                          isSelected,
                        ),
                      );
                    }

                    return DefaultYearBuilder(
                      year: year,
                      isSelected: isSelected,
                      onPress: () {
                        widget.onChangeYear(year);
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
