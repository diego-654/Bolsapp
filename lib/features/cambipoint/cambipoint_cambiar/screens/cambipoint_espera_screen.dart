import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointEsperaScreen extends ConsumerStatefulWidget {
  const CambipointEsperaScreen({super.key});

  @override
  CambipointEsperaState createState() => CambipointEsperaState();
}

class CambipointEsperaState extends ConsumerState<CambipointEsperaScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(cambipointCambiarProvider.notifier).funcionEspera();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.greenBackground : Colors.white,
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icons/cambix_icon.svg',
              height: 55,
              width: 69,
            ),
            const SizedBox(width: 15.91),
            SvgPicture.asset(
              isDarkMode
                  ? 'assets/icons/cambix_text_dark.svg'
                  : 'assets/icons/cambix_text_light.svg',
              height: 44,
              width: 148,
            ),
          ],
        ),
      ),
    );
  }
}
