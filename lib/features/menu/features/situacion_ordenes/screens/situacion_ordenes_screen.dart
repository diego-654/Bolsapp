import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class SituacionOrdenesScreen extends ConsumerStatefulWidget {
  const SituacionOrdenesScreen({super.key});

  @override
  SituacionOrdenesScreenState createState() => SituacionOrdenesScreenState();
}

class SituacionOrdenesScreenState
    extends ConsumerState<SituacionOrdenesScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Scaffold(
      backgroundColor:
          isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
      appBar: CustomMenuBar(
        onBack: () {
          AppRouter.pop('/menu-dashboard');
        },
        text: 'Situación de ordenes',
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                left: 32,
                right: 32,
                top: 70,
              ),
              child: Column(
                children: [
                  Text(
                    'Consulta el estado de tus\nordenes realizadas.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 60,
                  ),
                  _ItemSituacionOrdenes(
                    nameConsulta: 'Consulta de orden Renta fija',
                    function: () {
                      AppRouter.push('/orden-renta-fija');
                    },
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  _ItemSituacionOrdenes(
                    nameConsulta: 'Consulta de orden Renta variable',
                    function: () {
                      AppRouter.push('/orden-renta-variable');
                    },
                  ),
                  // const SizedBox(
                  //   height: 25,
                  // ),
                  // _ItemSituacionOrdenes(
                  //   nameConsulta: 'Consulta de orden Reporte',
                  //   function: () {},
                  // ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemSituacionOrdenes extends ConsumerWidget {
  const _ItemSituacionOrdenes({
    required this.nameConsulta,
    required this.function,
  });

  final String nameConsulta;
  final Function function;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextButton(
        onPressed: () {
          function();
        },
        style: TextButton.styleFrom(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                nameConsulta,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 16 / 16,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
            SvgPicture.asset(
              'assets/icons/arrow_right.svg',
              height: 30,
              width: 30,
            ),
          ],
        ),
      ),
    );
  }
}
