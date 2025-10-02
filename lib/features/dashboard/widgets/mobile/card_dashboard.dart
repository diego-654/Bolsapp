import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/mis_cuentas/provider/mis_cuentas_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardDashboard extends ConsumerStatefulWidget {
  const CardDashboard({
    super.key,
    required this.title,
    required this.valor,
    required this.porcentaje,
    this.location = '/dashboard',
    required this.icon,
  });

  final String title;
  final String valor;
  final String porcentaje;
  final String location;
  final String icon;

  @override
  CardDashboardState createState() => CardDashboardState();
}

class CardDashboardState extends ConsumerState<CardDashboard> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    double porcentaje = 0;

    if (double.tryParse(widget.porcentaje.replaceAll("%", "")) != null) {
      //se agrega esta validacion por que a veces el servicio devuelve "NaN%"
      if (double.tryParse(widget.porcentaje.replaceAll("%", ""))!.isFinite) {
        porcentaje = double.tryParse(widget.porcentaje.replaceAll("%", ""))!;
      }
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          if (widget.location == '/mi-cuenta-soles' ||
              widget.location == '/mi-cuenta-dolares') {
            ref
                .read(cuentaProvider.notifier)
                .changePreviusScreen(PreviousScreen.dashboard);
          }

          AppRouter.push(widget.location);
        },
        child: Container(
          padding: const EdgeInsets.only(
            top: 10,
            left: 10,
            right: 10,
            bottom: 12,
          ),
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.cardDark : Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: isDarkMode
                          ? AppColors.backgroundDark
                          : AppColors.casiBlanco2,
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        widget.icon,
                        height: 25.6,
                        width: 25.6,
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
                    width: 12,
                  ),
                  Text(
                    widget.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 12,
              ),
              Text(
                widget.valor,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 19.2 / 16,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              const SizedBox(
                height: 9.5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    '$porcentaje%',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 14.4 / 12,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              SizedBox(
                height: 5,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: LinearProgressIndicator(
                    value: porcentaje / 100,
                    backgroundColor: AppColors.plomo8,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AppColors.ctaC300),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
