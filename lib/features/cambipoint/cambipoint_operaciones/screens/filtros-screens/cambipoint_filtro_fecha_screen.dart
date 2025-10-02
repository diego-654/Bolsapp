import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/data/months.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/widgets/input_fecha.dart';
import 'package:sab_bolsapp/features/shared/data/dias.dart';
import 'package:sab_bolsapp/features/shared/data/meses.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/calendar_wydnex/calendar_wydnex.dart';
import 'package:sab_bolsapp/features/shared/widgets/calendar_wydnex/enums/enums.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_fecha_registro_mobile.dart';

class CambipointFiltroFechaScreen extends ConsumerStatefulWidget {
  const CambipointFiltroFechaScreen({super.key});

  @override
  CambipointFiltroFechaScreenState createState() =>
      CambipointFiltroFechaScreenState();
}

class CambipointFiltroFechaScreenState
    extends ConsumerState<CambipointFiltroFechaScreen> {
  SelectorFecha selector = SelectorFecha.fechaDesde;
  DateTime? fechaDesde;
  DateTime? fechaHasta;

  @override
  void initState() {
    super.initState();
    final cambipointOperacionesState = ref.read(cambipointOperacionesProvider);
    fechaDesde = cambipointOperacionesState.fechaDesde;
    fechaHasta = cambipointOperacionesState.fechaHasta;

    if (fechaDesde != null && fechaHasta != null) {
      selector = SelectorFecha.fechaHasta;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    return Scaffold(
      appBar: CustomCambipointAppBar(
        onBack: () {
          context.pop();
        },
        text: 'Fecha de operación',
      ),
      body: Container(
        color: isDarkMode ? AppColors.greenBackground : Colors.white,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              sliver: SliverToBoxAdapter(
                child: Center(
                  child: Text(
                    'Selecciona un rango de\nfechas para tu búsqueda',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      color: isDarkMode
                          ? Colors.white
                          : AppColors.greenBackground2,
                      height: 18 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              sliver: SliverToBoxAdapter(
                child: SizedBox(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selector = SelectorFecha.fechaDesde;
                          });
                        },
                        child: InputFecha(
                          labelText: 'Desde',
                          fecha: fechaDesde != null
                              ? '${fechaDesde.toString().substring(8, 10)}/${fechaDesde.toString().substring(5, 7)}/${fechaDesde.toString().substring(2, 4)}'
                              : '',
                          onChangedFecha: (value) {},
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selector = SelectorFecha.fechaHasta;
                          });
                        },
                        child: InputFecha(
                          labelText: 'Hasta',
                          fecha: fechaHasta != null
                              ? '${fechaHasta.toString().substring(8, 10)}/${fechaHasta.toString().substring(5, 7)}/${fechaHasta.toString().substring(2, 4)}'
                              : '',
                          onChangedFecha: (value) {},
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 24, left: 24, right: 24),
              sliver: SliverToBoxAdapter(
                child: Container(
                  width: 366,
                  height: 315,
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? AppColors.greenBackgroundPopup
                        : AppColors.green30,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDarkMode
                          ? AppColors.greenBackgroundPopup
                          : AppColors.green8,
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: CalendarWydnex(
                    backgroundColor: isDarkMode
                        ? AppColors.greenBackgroundPopup
                        : AppColors.green30,
                    singleSelectedDay: selector == SelectorFecha.fechaDesde
                        ? fechaDesde
                        : fechaHasta,
                    onChangeSelectedDay: (singleSelectedDay) {
                      if (selector == SelectorFecha.fechaDesde) {
                        setState(() {
                          fechaDesde = singleSelectedDay;
                          selector = SelectorFecha.fechaHasta;
                        });
                      } else {
                        setState(() {
                          fechaHasta = singleSelectedDay;
                        });
                      }
                    },
                    headerBuilder: (month, year) {
                      return Text(
                        '${meses[month - 1]} - $year',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                          color: isDarkMode
                              ? AppColors.green1
                              : AppColors.greenBackground2,
                          height: 20 / 18,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      );
                    },
                    header2Builder: (year) {
                      return Text(
                        '$year',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                          color: isDarkMode
                              ? AppColors.green1
                              : AppColors.greenBackground2,
                          height: 20 / 18,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      );
                    },
                    header3Builder: (yearStart, yearEnd) {
                      return Text(
                        '$yearStart - $yearEnd',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                          color: isDarkMode
                              ? AppColors.green1
                              : AppColors.greenBackground2,
                          height: 20 / 18,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      );
                    },
                    leftButtonIcon: () {
                      return SvgPicture.asset(
                        'assets/icons/arrow_left_calendar.svg',
                        height: 24,
                        width: 24,
                        colorFilter: ColorFilter.mode(
                          isDarkMode
                              ? Colors.white
                              : AppColors.greenBackground2,
                          BlendMode.srcIn,
                        ),
                      );
                    },
                    rightButtonIcon: () {
                      return SvgPicture.asset(
                        'assets/icons/arrow_right_calendar.svg',
                        height: 24,
                        width: 24,
                        colorFilter: ColorFilter.mode(
                          isDarkMode
                              ? Colors.white
                              : AppColors.greenBackground2,
                          BlendMode.srcIn,
                        ),
                      );
                    },
                    headerPadding: const EdgeInsets.only(
                      bottom: 24,
                    ),
                    weekdayBuilder: (weekday, weekdayName) {
                      return Text(
                        dias[weekday],
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                          color:
                              isDarkMode ? AppColors.green8 : AppColors.green5,
                          height: 12 / 10,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      );
                    },
                    weekdayPadding: const EdgeInsets.only(
                      bottom: 16,
                    ),
                    dividerBuilder: () {
                      return const SizedBox(height: 0);
                    },
                    monthBuilder: (month, isSelected) {
                      Color colorText = isDarkMode
                          ? Colors.white
                          : AppColors.greenBackground2;
                      Color color = Colors.transparent;
                      if (isSelected) {
                        color = isDarkMode
                            ? AppColors.greenBackground
                            : AppColors.primario300;
                        colorText = isDarkMode
                            ? AppColors.greenBackground
                            : Colors.white;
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
                              fontFamily: 'Inter',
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
                          isDarkMode ? Colors.white : AppColors.primario300;
                      Color color = Colors.transparent;
                      if (isSelected) {
                        color =
                            isDarkMode ? Colors.white : AppColors.primario300;
                        colorText =
                            isDarkMode ? AppColors.primario300 : Colors.white;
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
                              fontFamily: 'Inter',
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
                      Color colorText = isDarkMode
                          ? Colors.white
                          : AppColors.greenBackground2;
                      Color color = Colors.transparent;
                      BoxShape shape = BoxShape.circle;

                      if (isToday) {
                        color = const Color(0xFF16a24f);
                        colorText = Colors.white;
                      }

                      if (isSelectedDay) {
                        color =
                            isDarkMode ? AppColors.green14 : AppColors.green1;
                        colorText = isDarkMode
                            ? AppColors.greenBackground
                            : AppColors.neutralBlueBlack;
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
                              fontFamily: 'Inter',
                              color: colorText,
                              height: 16 / 14,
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
                      if (day.isAfter(DateTime.now())) {
                        return true;
                      }
                      // que no permita seleccionar la fecha hasta en una fecha antes de la fecha desde
                      if (selector == SelectorFecha.fechaHasta &&
                          fechaDesde != null &&
                          day.isBefore(fechaDesde!)) {
                        return true;
                      }
                      // que no permita seleccionar la fecha desde en una fecha despues de la fecha hasta
                      if (selector == SelectorFecha.fechaHasta &&
                          fechaHasta != null &&
                          day.isAfter(fechaHasta!)) {
                        return true;
                      }
                      return false;
                    },
                    mode: Mode.single,
                    selector: Selector.all,
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 24, left: 23, right: 23),
              sliver: SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selector = SelectorFecha.fechaDesde;
                          fechaDesde = null;
                          fechaHasta = null;
                        });
                      },
                      child: Container(
                        width: 165,
                        height: 58,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isDarkMode ? Colors.white : AppColors.green5,
                          ),
                          color: isDarkMode
                              ? AppColors.greenBackground
                              : Colors.white,
                        ),
                        child: Center(
                          child: Text(
                            'Restaurar',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.greenBackground2,
                              height: 18 / 16,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      ),
                    ),
                    CustomButton(
                      text: 'Aplicar',
                      isEnabled: fechaHasta != null && fechaDesde != null,
                      onTap: () async {
                        setState(() {
                          selector = SelectorFecha.fechaHasta;
                        });
                        ref
                            .read(cambipointOperacionesProvider.notifier)
                            .setFechaDesde(fechaDesde);
                        ref
                            .read(cambipointOperacionesProvider.notifier)
                            .setFechaHasta(fechaHasta);
                        await ref
                            .read(cambipointOperacionesProvider.notifier)
                            .getOperaciones();
                        ref
                            .read(loaderProvider.notifier)
                            .dismissCambipointLoader();
                        routerMobile.go('/cambipoint-operaciones');
                      },
                      width: 165,
                      height: 58,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
