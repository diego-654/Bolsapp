import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/data/months.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/provider/orden_renta_fija_provider.dart';
import 'package:sab_bolsapp/features/shared/data/dias.dart';
import 'package:sab_bolsapp/features/shared/data/meses.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/calendar_wydnex/calendar_wydnex.dart';
import 'package:sab_bolsapp/features/shared/widgets/calendar_wydnex/enums/enums.dart';

class FiltroFechaRegistroMobile2 extends ConsumerStatefulWidget {
  const FiltroFechaRegistroMobile2({
    super.key,
    required this.fechaDesde,
    required this.fechaHasta,
    required this.buscar,
    required this.textoConfirmacion,
  });

  @override
  FiltroFechaRegistroMobileState createState() =>
      FiltroFechaRegistroMobileState();

  final DateTime? fechaDesde;
  final DateTime? fechaHasta;
  final void Function(DateTime? fechaDesde, DateTime? fechaHasta) buscar;
  final String textoConfirmacion;
}

class FiltroFechaRegistroMobileState
    extends ConsumerState<FiltroFechaRegistroMobile2> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (ref.watch(ordenRentaFijaProvider).filtro ==
          EnumFiltroOrdenRentaFija.fechaRegistro) {
        openDialogCalendar();
      }
    });
  }

  openDialogCalendar() {
    showDialog(
      context: context,
      builder: (context) {
        return CalendarDialog(
          fechaDesde: widget.fechaDesde,
          fechaHasta: widget.fechaHasta,
          buscar: widget.buscar,
          textoConfirmacion: widget.textoConfirmacion,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        padding:
            const EdgeInsets.only(left: 13, right: 13, top: 12, bottom: 12),
        decoration: const BoxDecoration(
          color: AppColors.primario300,
        ),
        width: double.infinity,
        height: 73,
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            height: 49,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      openDialogCalendar();
                    },
                    child: Row(
                      children: [
                        const Text(
                          'Desde: ',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.ctaC300,
                            height: 16.8 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        Text(
                          widget.fechaDesde == null
                              ? 'dd/mm/aaaa'
                              : DateFormat('dd-MM-yyy')
                                  .format(widget.fechaDesde!),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primario300,
                            height: 16.8 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const Spacer(),
                        const Text(
                          'Hasta: ',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.ctaC300,
                            height: 16.8 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        Text(
                          widget.fechaHasta == null
                              ? 'dd/mm/aaaa'
                              : DateFormat('dd-MM-yyy')
                                  .format(widget.fechaHasta!),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primario300,
                            height: 16.8 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: 30,
                  height: 30,
                  child: TextButton(
                    onPressed: () {
                      ref
                          .read(ordenRentaFijaProvider.notifier)
                          .changeFechaRegistroDesde(null);
                      ref
                          .read(ordenRentaFijaProvider.notifier)
                          .changeFechaRegistroHasta(null);
                    },
                    style: TextButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: EdgeInsets.zero,
                    ),
                    child: Center(
                      child: SvgPicture.asset('assets/icons/x_circle_solid.svg',
                          width: 24,
                          height: 24,
                          colorFilter: const ColorFilter.mode(
                              AppColors.primario300, BlendMode.srcIn)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum SelectorFecha { fechaDesde, fechaHasta }

class CalendarDialog extends ConsumerStatefulWidget {
  const CalendarDialog(
      {super.key,
      required this.fechaDesde,
      required this.fechaHasta,
      required this.buscar,
      required this.textoConfirmacion});
  final DateTime? fechaDesde;
  final DateTime? fechaHasta;

  final String textoConfirmacion;

  final void Function(DateTime? fechaDesde, DateTime? fechaHasta) buscar;

  @override
  CalendarDialogState createState() => CalendarDialogState();
}

class CalendarDialogState extends ConsumerState<CalendarDialog> {
  SelectorFecha selector = SelectorFecha.fechaDesde;
  DateTime? fechaDesde;
  DateTime? fechaHasta;

  @override
  void initState() {
    super.initState();
    setState(() {
      fechaDesde = widget.fechaDesde;
      fechaHasta = widget.fechaHasta;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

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
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: isDarkMode
                        ? AppColors.backgroundDark
                        : AppColors.casiBlanco2,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/calendar_cuentas.svg',
                      height: 30,
                      width: 30,
                      colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.secundariosSec08
                            : AppColors.primario300,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  'Fecha de Registro:',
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
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Desde:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 19.2 / 16,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const SizedBox(
                            height: 9.5,
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selector = SelectorFecha.fechaDesde;
                              });
                            },
                            child: ContainerFormulario2(
                              height: 48,
                              padding: const EdgeInsets.only(
                                left: 12,
                              ),
                              hasFocus: selector == SelectorFecha.fechaDesde,
                              completed: fechaDesde != null,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      fechaDesde == null
                                          ? 'dd/mm/aaaa'
                                          : DateFormat('dd-MM-yyy')
                                              .format(fechaDesde!),
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                        height: 1,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hasta:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 19.2 / 16,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const SizedBox(
                            height: 9.5,
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selector = SelectorFecha.fechaHasta;
                              });
                            },
                            child: ContainerFormulario2(
                              height: 48,
                              padding: const EdgeInsets.only(
                                left: 12,
                              ),
                              hasFocus: selector == SelectorFecha.fechaHasta,
                              completed: fechaHasta != null,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      fechaHasta == null
                                          ? 'dd/mm/aaaa'
                                          : DateFormat('dd-MM-yyy')
                                              .format(fechaHasta!),
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                        height: 1,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 16,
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
                    singleSelectedDay: selector == SelectorFecha.fechaDesde
                        ? fechaDesde
                        : fechaHasta,
                    onChangeSelectedDay: (singleSelectedDay) {
                      if (selector == SelectorFecha.fechaDesde) {
                        setState(() {
                          fechaDesde = singleSelectedDay;
                        });
                      } else {
                        setState(() {
                          fechaHasta = singleSelectedDay;
                        });
                      }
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
                      if (selector == SelectorFecha.fechaDesde &&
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
                const SizedBox(
                  height: 16,
                ),
                ButtonSession(
                  textButton: 'Listo',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  functionButton: () {
                    context.pop();
                    // widget.buscar(fechaDesde, fechaHasta);
                    showDialog(
                      context: context,
                      builder: (context) {
                        return ConfirmacionDialog(
                          fechaDesde: fechaDesde,
                          fechaHasta: fechaHasta,
                          buscar: widget.buscar,
                          textoConfirmacion: widget.textoConfirmacion,
                        );
                      },
                    );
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

class ConfirmacionDialog extends ConsumerWidget {
  const ConfirmacionDialog(
      {super.key,
      required this.fechaDesde,
      required this.fechaHasta,
      required this.buscar,
      required this.textoConfirmacion});

  final DateTime? fechaDesde;
  final DateTime? fechaHasta;
  final void Function(DateTime? fechaDesde, DateTime? fechaHasta) buscar;
  final String textoConfirmacion;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return AlertDialog(
      contentPadding: const EdgeInsets.only(top: 14, left: 23, right: 9),
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: 366,
        height: 350,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: SvgPicture.asset('assets/icons/x_circle_fondos.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                        isDarkMode ? Colors.white : AppColors.primario300,
                        BlendMode.srcIn)),
              ),
            ),
            Center(
                child: Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Column(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: isDarkMode
                          ? AppColors.backgroundDark
                          : AppColors.casiBlanco2,
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/icons/calendar_cuentas.svg',
                        height: 30,
                        width: 30,
                        colorFilter: ColorFilter.mode(
                          isDarkMode
                              ? AppColors.secundariosSec08
                              : AppColors.primario300,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Text(
                    'Fecha de Registro',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 35,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Desde:',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: isDarkMode
                                    ? Colors.white
                                    : AppColors.primario300,
                                height: 19.2 / 16,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Container(
                              height: 58,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                      color: isDarkMode
                                          ? AppColors.white
                                          : AppColors.primario300,
                                      width: 1)),
                              child: Center(
                                child: Text(
                                  fechaDesde == null
                                      ? 'dd/mm/aaaa'
                                      : DateFormat('dd/MM/yyyy')
                                          .format(fechaDesde!),
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: fechaDesde == null
                                        ? AppColors.primarioLight
                                        : isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                    height: 16 / 16,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hasta:',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: isDarkMode
                                    ? Colors.white
                                    : AppColors.primario300,
                                height: 19.2 / 16,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Container(
                              height: 58,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                      color: isDarkMode
                                          ? AppColors.white
                                          : AppColors.primario300,
                                      width: 1)),
                              child: Center(
                                child: Text(
                                  fechaHasta == null
                                      ? 'dd/mm/aaaa'
                                      : DateFormat('dd/MM/yyyy')
                                          .format(fechaHasta!),
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: fechaHasta == null
                                        ? AppColors.primarioLight
                                        : isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                    height: 16 / 16,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  ButtonSession(
                    textButton: textoConfirmacion,
                    functionButton: () {
                      context.pop();
                      buscar(fechaDesde, fechaHasta);
                    },
                  )
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
