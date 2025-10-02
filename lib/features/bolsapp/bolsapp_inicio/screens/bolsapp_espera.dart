import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class BolsappEsperaScreen extends ConsumerStatefulWidget {
  const BolsappEsperaScreen({super.key});

  @override
  BolsappEsperaState createState() => BolsappEsperaState();
}

class BolsappEsperaState extends ConsumerState<BolsappEsperaScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(bolsappInicioProvider.notifier).initData();
      ref.read(bolsappInicioProvider.notifier).funcionEspera();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icons/bolsapp_icon.svg',
              height: 55,
              width: 55,
            ),
            const SizedBox(
              width: 15,
            ),
            Text(
              'Bolsapp',
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.w800,
                color: isDarkMode ? Colors.white : AppColors.primario300,
                height: 24 / 20,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
