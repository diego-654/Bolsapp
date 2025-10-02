import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class SwitchMoneda extends ConsumerStatefulWidget {
  const SwitchMoneda({
    super.key,
    this.onChange,
  });

  final void Function()? onChange;

  @override
  SwitchMonedaState createState() => SwitchMonedaState();
}

class SwitchMonedaState extends ConsumerState<SwitchMoneda> {
  final double _thumbSize = 24.62;
  double width = 80;
  double height = 32;
  double paddingLateral = 3;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final labelSize = width - 2 * paddingLateral - _thumbSize;
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final moneda = ref.watch(monedaProvider).tipoMoneda;
    return MouseRegion(
      cursor: MaterialStateMouseCursor.clickable,
      child: GestureDetector(
        onTap: () async {
          await ref.read(monedaProvider.notifier).switchMoneda();
          if (widget.onChange != null) {
            widget.onChange!();
          }
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: isDarkMode
                  ? AppColors.colorDarkSwitch
                  : AppColors.casiBlanco2,
              border: Border.all(
                color: const Color(0xff1164E7),
                width: 2.0,
              ),
            ),
            child: Center(
              child: SizedBox(
                height: _thumbSize,
                child: Stack(
                  children: [
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 300),
                      left: moneda == TipoMoneda.pen
                          ? 0
                          : -(labelSize - paddingLateral),
                      curve: Curves.decelerate,
                      child: Row(
                        children: [
                          Container(
                            width: labelSize,
                            padding: EdgeInsets.only(
                              left: paddingLateral,
                            ),
                            child: Center(
                              child: Text(
                                'PEN',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 1,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            width: _thumbSize,
                            height: _thumbSize,
                            decoration: BoxDecoration(
                              color: const Color(0xff1164E7),
                              borderRadius: BorderRadius.circular(15)
                                  .subtract(BorderRadius.circular(1)),
                            ),
                          ),
                          Container(
                            width: labelSize,
                            padding: EdgeInsets.only(
                              right: paddingLateral,
                            ),
                            child: Center(
                              child: Text(
                                'USD',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 1,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
