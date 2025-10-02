import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/data/months.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/shared/data/dias.dart';
import 'package:sab_bolsapp/features/shared/data/meses.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/calendar_wydnex/calendar_wydnex.dart';
import 'package:sab_bolsapp/features/shared/widgets/calendar_wydnex/enums/enums.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';

class FiltroFechaVencimiento extends ConsumerStatefulWidget {
  const FiltroFechaVencimiento({
    super.key,
  });

  @override
  CalendarDialogState createState() => CalendarDialogState();
}

class CalendarDialogState extends ConsumerState<FiltroFechaVencimiento> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(bolsappNegProvider2.notifier).getDiasFeriados();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final bolsappNegState = ref.watch(bolsappNegProvider2);

    return AlertDialog(
      elevation: 0,
      contentPadding: EdgeInsets.zero,
      content: Stack(
        children: [
          Container(
            width: 366,
            padding:
                const EdgeInsets.only(left: 15, right: 15, top: 36, bottom: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: isDarkMode ? AppColors.cardDark : AppColors.white,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  height: 15,
                ),
                Text(
                  'Fecha de vencimiento',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 19.2 / 16,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(
                  height: 33.5,
                ),
                Container(
                  height: 58,
                  width: double.infinity,
                  padding: const EdgeInsets.only(left: 15, top: 20, right: 15),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.ctaC300, width: 1)),
                  child: Text(
                    bolsappNegState.fechaVencimiento == null
                        ? 'dd/mm/aaaa'
                        : DateFormat('dd/MM/yyyy')
                            .format(bolsappNegState.fechaVencimiento!),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 16 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ),
                Container(
                  height: 321,
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? AppColors.primariosDarkPri4
                        : AppColors.grisesLightgray07,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: CalendarWydnex(
                    backgroundColor: isDarkMode
                        ? AppColors.primariosDarkPri4
                        : AppColors.grisesLightgray07,
                    singleSelectedDay: bolsappNegState.fechaVencimiento,
                    onChangeSelectedDay: (singleSelectedDay) {
                      ref
                          .read(bolsappNegProvider2.notifier)
                          .changeFechaVencimiento(singleSelectedDay);
                    },
                    headerBuilder: (month, year) {
                      return Text(
                        '${meses[month - 1]} $year',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 17 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      );
                    },
                    header2Builder: (year) {
                      return Text(
                        '$year',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 17 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      );
                    },
                    header3Builder: (yearStart, yearEnd) {
                      return Text(
                        '$yearStart - $yearEnd',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 17 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      );
                    },
                    leftButtonIcon: () {
                      return SvgPicture.asset(
                        'assets/icons/arrow_left_calendar.svg',
                        height: 16,
                        width: 16,
                        colorFilter: ColorFilter.mode(
                          isDarkMode ? AppColors.white : AppColors.primario300,
                          BlendMode.srcIn,
                        ),
                      );
                    },
                    rightButtonIcon: () {
                      return SvgPicture.asset(
                        'assets/icons/arrow_right_calendar.svg',
                        height: 16,
                        width: 16,
                        colorFilter: ColorFilter.mode(
                          isDarkMode ? AppColors.white : AppColors.primario300,
                          BlendMode.srcIn,
                        ),
                      );
                    },
                    headerPadding: const EdgeInsets.only(
                      bottom: 17,
                    ),
                    weekdayBuilder: (weekday, weekdayName) {
                      return Text(
                        dias[weekday],
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 12 / 10,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      );
                    },
                    weekdayPadding: const EdgeInsets.only(
                      top: 18.5,
                      bottom: 10,
                    ),
                    dividerBuilder: () {
                      return Container(
                        height: 0.8,
                        color: AppColors.primarioLight,
                      );
                    },
                    monthBuilder: (month, isSelected) {
                      Color colorText =
                          isDarkMode ? AppColors.white : AppColors.primario300;
                      Color color = Colors.transparent;
                      if (isSelected) {
                        color =
                            isDarkMode ? Colors.white : AppColors.primario300;
                        colorText = isDarkMode
                            ? AppColors.primario300
                            : AppColors.white;
                      }

                      return Container(
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        height: double.maxFinite,
                        width: double.maxFinite,
                        child: Center(
                          child: Text(
                            months[month - 1].substring(0, 3),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: colorText,
                              height: 1,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      );
                    },
                    yearBuilder: (year, isSelected) {
                      Color colorText =
                          isDarkMode ? AppColors.white : AppColors.primario300;
                      Color color = Colors.transparent;
                      if (isSelected) {
                        color =
                            isDarkMode ? Colors.white : AppColors.primario300;
                        colorText = isDarkMode
                            ? AppColors.primario300
                            : AppColors.white;
                      }

                      return Container(
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        height: double.maxFinite,
                        width: double.maxFinite,
                        child: Center(
                          child: Text(
                            year.toString(),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: colorText,
                              height: 1,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      );
                    },
                    dayPadding: EdgeInsets.zero,
                    dayBuilder: (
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
                    ) {
                      if (isPreviusMonth || isNextMonth) {
                        return null;
                      }
                      Color colorText =
                          isDarkMode ? Colors.white : AppColors.primario300;
                      Color color = Colors.transparent;
                      BoxShape shape = BoxShape.circle;

                      if (isToday) {
                        color = const Color(0xFF16a24f);
                        colorText = Colors.white;
                      }

                      if (isSelectedDay) {
                        color = const Color(0xFF317aff);
                        colorText = Colors.white;
                      }

                      if (isHovered) {
                        color = const Color(0xFF317aff).withOpacity(0.6);
                        colorText = Colors.white;
                      }

                      if (isDisabled) {
                        color = Colors.transparent;
                        colorText = AppColors.textDesactivado.withOpacity(0.4);
                      }

                      return Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          shape: shape,
                          color: color,
                        ),
                        child: Center(
                          child: Text(
                            day.day.toString(),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: colorText,
                              height: 16.71 / 14,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      );
                    },
                    disabledDay: (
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
                    ) {
                      //dias despues a hoy
                      if (day.isBefore(DateTime.now())) {
                        return true;
                      }
                      // que no permita seleccionar la fecha hasta en una fecha antes de la fecha desde
                      // if (selector == SelectorFecha.fechaHasta &&
                      //     fechaVencimiento != null &&
                      //     day.isBefore(fechaVencimiento!)) {
                      //   return true;
                      // }
                      // que no permita seleccionar la fecha desde en una fecha despues de la fecha hasta
                      // if (selector == SelectorFecha.fechaDesde &&
                      //     fechaHasta != null &&
                      //     day.isAfter(fechaHasta!)) {
                      //   return true;
                      // }
                      
                      // Desactivar sábados (6) y domingos (7)
                      if (day.weekday == DateTime.saturday ||
                          day.weekday == DateTime.sunday) {
                        return true;
                      }

                      //si es dia feriado
                      if (bolsappNegState.diasFeriados.contains(day)) {
                        return true;
                      }
                      return false;
                    },
                    mode: Mode.single,
                    selector: Selector.all,
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                ButtonSession(
                  textButton: 'Listo',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  functionButton: () {
                    context.pop();
                  },
                  height: 58,
                ),
              ],
            ),
          ),
          Positioned(
            right: 12,
            top: 12,
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: SvgPicture.asset(
                  'assets/icons/x_circle.svg',
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? Colors.white : AppColors.primario300,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
