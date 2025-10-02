import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class OrdenExitoScreen extends ConsumerStatefulWidget {
  const OrdenExitoScreen({super.key});

  @override
  OrdenExitoScreenState createState() => OrdenExitoScreenState();
}

class OrdenExitoScreenState extends ConsumerState<OrdenExitoScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Orden de compra',
        onBack: () {
          context.pop();
        },
      ),
      body: Container(
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
          border: Border(
            top: BorderSide(
              color: isDarkMode ? Colors.transparent : AppColors.griseslight,
              width: 2.0,
            ),
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.only(
                    left: 20, right: 20, top: 48, bottom: 40),
                child: Column(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/celular_ilustracion.svg',
                      height: 189,
                      width: 170,
                    ),
                    const SizedBox(
                      height: 31.83,
                    ),
                    Text(
                      'La orden ha sido generada correctamente.\n\nEl equipo de trading colocará la orden en el mercado. El estado de la orden será actualizadoluego del cierre de mercado.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(
                      height: 37,
                    ),
                    // Container(
                    //   height: 79,
                    //   padding: const EdgeInsets.only(left: 10, right: 12),
                    //   decoration: BoxDecoration(
                    //       color: switchState.isDarkMode
                    //           ? AppColors.cardDark
                    //           : AppColors.casiBlanco2,
                    //       border: switchState.isDarkMode
                    //           ? null
                    //           : Border.all(color: AppColors.textNoSeleccionado),
                    //       borderRadius: BorderRadius.circular(12)),
                    //   child: Row(
                    //     children: [
                    //       Padding(
                    //         padding: const EdgeInsets.only(right: 16),
                    //         child: Container(
                    //           width: 52,
                    //           height: 52,
                    //           decoration: BoxDecoration(
                    //             borderRadius: BorderRadius.circular(10),
                    //             color: switchState.isDarkMode
                    //                 ? AppColors.backgroundDark
                    //                 : Colors.white,
                    //           ),
                    //           child: Center(
                    //             child: SvgPicture.asset(
                    //               'assets/icons/bank-note-01.svg',
                    //               height: 30,
                    //               width: 30,
                    //               colorFilter: ColorFilter.mode(
                    //                 switchState.isDarkMode
                    //                     ? AppColors.secundariosSec08
                    //                     : AppColors.primario300,
                    //                 BlendMode.srcIn,
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //       ),
                    //       Text(
                    //         'Ordenes vigentes',
                    //         style: TextStyle(
                    //           fontSize: 18,
                    //           fontWeight: FontWeight.w500,
                    //           color: switchState.isDarkMode
                    //               ? Colors.white
                    //               : AppColors.primario300,
                    //           height: 21.6 / 18,
                    //           leadingDistribution: TextLeadingDistribution.even,
                    //         ),
                    //       ),
                    //       const Spacer(),
                    //       SvgPicture.asset(
                    //           'assets/icons/chevron_right_icon.svg',
                    //           width: 34,
                    //           height: 34,
                    //           colorFilter: ColorFilter.mode(
                    //               switchState.isDarkMode
                    //                   ? AppColors.secundariosLight02
                    //                   : AppColors.ctaC300,
                    //               BlendMode.srcIn)),
                    //     ],
                    //   ),
                    // ),
                    // const SizedBox(
                    //   height: 37,
                    // ),
                    GestureDetector(
                      onTap: () {
                        context.pop();
                        context.pop();
                        context.pop();
                        context.pop();
                        context.pop();
                      },
                      child: const Text(
                        'Regresar a inicio',
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.ctaC300,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.ctaC300,
                          height: 16 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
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
