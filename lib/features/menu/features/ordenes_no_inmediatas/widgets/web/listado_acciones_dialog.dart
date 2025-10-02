import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/web/card_listado_acciones.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ListadoAccionesDialog extends ConsumerStatefulWidget {
  const ListadoAccionesDialog({
    super.key,
  });

  @override
  ListadoAccionesDialogState createState() => ListadoAccionesDialogState();
}

class ListadoAccionesDialogState extends ConsumerState<ListadoAccionesDialog> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return AlertDialog(
      contentPadding: const EdgeInsets.only(
        top: 14,
      ),
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri3 : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: 766,
        height: 620,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: SvgPicture.asset(
                    'assets/icons/x_circle_fondos.svg',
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
            Center(
                child: Column(
              children: [
                Text(
                  'Listado de acciones',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 21.6 / 18,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  height: 54,
                  width: double.infinity,
                  color: isDarkMode
                      ? AppColors.cardDark
                      : AppColors.primariosLightPri5,
                  padding: const EdgeInsets.only(right: 40),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Center(
                          child: Text(
                            'Valor',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? AppColors.bodyB2B2Book
                                  : AppColors.white,
                              height: 16.8 / 14,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Center(
                          child: Text(
                            'Disponibles',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? AppColors.bodyB2B2Book
                                  : AppColors.white,
                              height: 16.8 / 14,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Center(
                          child: Text(
                            'Cantidad bloqueada',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? AppColors.bodyB2B2Book
                                  : AppColors.white,
                              height: 16.8 / 14,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Center(
                          child: Text(
                            'Total de acciones (Web)',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? AppColors.bodyB2B2Book
                                  : AppColors.white,
                              height: 16.8 / 14,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 10, top: 10, bottom: 10),
                child: RawScrollbar(
                  thumbColor: AppColors.backgroundDark,
                  trackColor: AppColors.gray06,
                  thickness: 10.0, // Grosor de la barra de desplazamiento
                  controller: _scrollController,
                  radius: const Radius.circular(
                      10.0), // Radio de la barra de desplazamiento
                  thumbVisibility:
                      true, // Mostrar siempre la barra de desplazamiento
                  trackVisibility:
                      true, // Mostrar siempre la pista de la barra de desplazamiento
                  child: CustomScrollView(
                    controller: _scrollController, // Asigna el controlador
                    slivers: [
                      SliverPadding(
                        padding: EdgeInsets.only(right: 30),
                        sliver: SliverList.builder(
                          itemBuilder: (context, index) {
                            return Center(
                              child: CardListadoAccionesWeb(
                                onPress: () {},
                              ),
                            );
                          },
                          itemCount: 30,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
