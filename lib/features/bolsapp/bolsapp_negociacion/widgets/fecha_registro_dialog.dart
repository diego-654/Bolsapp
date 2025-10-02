// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:go_router/go_router.dart';
// import 'package:intl/intl.dart';
// import 'package:sab_bolsapp/constants/app_colors.dart';
// import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider.dart';
// import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/calendar_range.dart';
// import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/confirmacion_dialog.dart';
// import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
// import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

// class FechaRegistroDialog extends ConsumerStatefulWidget {
//   const FechaRegistroDialog({
//     super.key,
//   });

//   @override
//   FechaRegistroDialogState createState() => FechaRegistroDialogState();
// }

// class FechaRegistroDialogState extends ConsumerState<FechaRegistroDialog> {
//   @override
//   void initState() {
//     super.initState();

//     Future.microtask(() {
//       ref.read(bolsappNegProvider.notifier).initData();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDarkMode = ref.read(switchProvider).isDarkMode;
//     final bolsappNegState = ref.watch(bolsappNegProvider);

//     return AlertDialog(
//       contentPadding: const EdgeInsets.only(top: 14, left: 23, right: 9),
//       backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
//       surfaceTintColor: Colors.transparent,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//       ),
//       content: Container(
//         constraints: const BoxConstraints(maxHeight: 650),
//         width: 366,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             MouseRegion(
//               cursor: SystemMouseCursors.click,
//               child: GestureDetector(
//                 onTap: () {
//                   Navigator.of(context).pop();
//                 },
//                 child: SvgPicture.asset('assets/icons/x_circle_fondos.svg',
//                     width: 24,
//                     height: 24,
//                     colorFilter: ColorFilter.mode(
//                         isDarkMode ? Colors.white : AppColors.primario300,
//                         BlendMode.srcIn)),
//               ),
//             ),
//             Center(
//                 child: Padding(
//               padding: const EdgeInsets.only(right: 14),
//               child: Column(
//                 children: [
//                   Container(
//                     width: 52,
//                     height: 52,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                       color: isDarkMode
//                           ? AppColors.backgroundDark
//                           : AppColors.casiBlanco2,
//                     ),
//                     child: Center(
//                       child: SvgPicture.asset(
//                         'assets/icons/calendar_cuentas.svg',
//                         height: 30,
//                         width: 30,
//                         colorFilter: ColorFilter.mode(
//                           isDarkMode
//                               ? AppColors.secundariosSec08
//                               : AppColors.primario300,
//                           BlendMode.srcIn,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 15,
//                   ),
//                   Text(
//                     'Fecha de Registro',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                       color: isDarkMode ? Colors.white : AppColors.primario300,
//                       height: 19.2 / 16,
//                       leadingDistribution: TextLeadingDistribution.even,
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 15,
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Expanded(
//                         child: GestureDetector(
//                           onTap: () {
//                             ref
//                                 .read(bolsappNegProvider.notifier)
//                                 .changeRegistroFecha(RegistroFecha.desde);
//                           },
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Desde:',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w400,
//                                   color: isDarkMode
//                                       ? Colors.white
//                                       : AppColors.primario300,
//                                   height: 19.2 / 16,
//                                   leadingDistribution:
//                                       TextLeadingDistribution.even,
//                                 ),
//                               ),
//                               const SizedBox(
//                                 height: 10,
//                               ),
//                               Container(
//                                 height: 58,
//                                 padding:
//                                     const EdgeInsets.symmetric(horizontal: 5),
//                                 decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(10),
//                                     border: Border.all(
//                                         color: bolsappNegState.registroFecha ==
//                                                 RegistroFecha.desde
//                                             ? AppColors.ctaC300
//                                             : AppColors.primarioLight,
//                                         width: bolsappNegState.registroFecha ==
//                                                 RegistroFecha.desde
//                                             ? 1.5
//                                             : 1)),
//                                 child: Center(
//                                   child: Text(
//                                     bolsappNegState.fechaDesde == null
//                                         ? 'dd/mm/aaaa'
//                                         : DateFormat('dd/MM/yyyy').format(
//                                             bolsappNegState.fechaDesde!),
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w400,
//                                       color: bolsappNegState.fechaDesde == null
//                                           ? AppColors.primarioLight
//                                           : isDarkMode
//                                               ? Colors.white
//                                               : AppColors.primario300,
//                                       height: 16 / 16,
//                                       leadingDistribution:
//                                           TextLeadingDistribution.even,
//                                     ),
//                                   ),
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                       const SizedBox(
//                         width: 10,
//                       ),
//                       Expanded(
//                         child: GestureDetector(
//                           onTap: () {
//                             ref
//                                 .read(bolsappNegProvider.notifier)
//                                 .changeRegistroFecha(RegistroFecha.hasta);
//                           },
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Hasta:',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w400,
//                                   color: isDarkMode
//                                       ? Colors.white
//                                       : AppColors.primario300,
//                                   height: 19.2 / 16,
//                                   leadingDistribution:
//                                       TextLeadingDistribution.even,
//                                 ),
//                               ),
//                               const SizedBox(
//                                 height: 10,
//                               ),
//                               Container(
//                                 height: 58,
//                                 padding:
//                                     const EdgeInsets.symmetric(horizontal: 5),
//                                 decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(10),
//                                     border: Border.all(
//                                         color: bolsappNegState.registroFecha ==
//                                                 RegistroFecha.hasta
//                                             ? AppColors.ctaC300
//                                             : AppColors.primarioLight,
//                                         width: bolsappNegState.registroFecha ==
//                                                 RegistroFecha.hasta
//                                             ? 1.5
//                                             : 1)),
//                                 child: Center(
//                                   child: Text(
//                                     bolsappNegState.fechaHasta == null
//                                         ? 'dd/mm/aaaa'
//                                         : DateFormat('dd/MM/yyyy').format(
//                                             bolsappNegState.fechaHasta!),
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w400,
//                                       color: bolsappNegState.fechaHasta == null
//                                           ? AppColors.primarioLight
//                                           : isDarkMode
//                                               ? Colors.white
//                                               : AppColors.primario300,
//                                       height: 16 / 16,
//                                       leadingDistribution:
//                                           TextLeadingDistribution.even,
//                                     ),
//                                   ),
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 15,
//                   ),
//                   bolsappNegState.registroFecha == RegistroFecha.desde
//                       ? CalendarRange(
//                           fecha: bolsappNegState.fechaDesde,
//                           onChangeFecha: (fecha) {
//                             ref
//                                 .read(bolsappNegProvider.notifier)
//                                 .changeFechaDesde(fecha);
//                           },
//                         )
//                       : CalendarRange(
//                           fecha: bolsappNegState.fechaHasta,
//                           onChangeFecha: (fecha) {
//                             ref
//                                 .read(bolsappNegProvider.notifier)
//                                 .changeFechaHasta(fecha);
//                           },
//                         ),
//                   const SizedBox(
//                     height: 15,
//                   ),
//                   ButtonSession(
//                     inactivo: bolsappNegState.fechaDesde == null ||
//                         bolsappNegState.fechaHasta == null,
//                     textButton: 'Listo',
//                     functionButton: () {
//                       context.pop();
//                       showDialog(
//                         context: context,
//                         builder: (context) {
//                           return const ConfirmacionDialog();
//                         },
//                       );
//                     },
//                   )
//                 ],
//               ),
//             )),
//           ],
//         ),
//       ),
//     );
//   }
// }
