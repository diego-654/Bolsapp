import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class StepperWidget extends ConsumerStatefulWidget {
  final bool isDarkMode;
  final int currentStep;
  final List<String> stepNames;
  const StepperWidget({
    super.key,
    this.currentStep = 1,
    this.stepNames = const [
      'Cotización',
      'Cta. origen',
      'Cta. destino',
      'Confirmación',
    ],
    required this.isDarkMode,
  });

  @override
  StepperWidgetState createState() => StepperWidgetState();
}

class StepperWidgetState extends ConsumerState<StepperWidget> {
  final List<String> stepDarkImages = [
    'assets/icons/stepper-1-dark.svg',
    'assets/icons/stepper-2-dark.svg',
    'assets/icons/stepper-3-dark.svg',
    'assets/icons/stepper-4-dark.svg',
  ];
  final List<String> stepLightImages = [
    'assets/icons/stepper-1-light.svg',
    'assets/icons/stepper-2-light.svg',
    'assets/icons/stepper-3-light.svg',
    'assets/icons/stepper-4-light.svg',
  ];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    return SizedBox(
      width: 353,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 22, right: 30),
            child: SvgPicture.asset(
              isDarkMode
                  ? stepDarkImages[widget.currentStep - 1]
                  : stepLightImages[widget.currentStep - 1],
              height: 18,
              width: 301,
            ),
          ),
          const SizedBox(height: 19),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.stepNames[0],
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                  color: isDarkMode ? AppColors.green2 : AppColors.green10,
                  height: 12 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              Text(
                widget.stepNames[1],
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                  color: widget.currentStep >= 2
                      ? isDarkMode
                          ? AppColors.green2
                          : AppColors.green10
                      : isDarkMode
                          ? Colors.white
                          : AppColors.green8,
                  height: 12 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              Text(
                widget.stepNames[2],
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                  color: widget.currentStep >= 3
                      ? isDarkMode
                          ? AppColors.green2
                          : AppColors.green10
                      : isDarkMode
                          ? Colors.white
                          : AppColors.green8,
                  height: 12 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              Text(
                widget.stepNames[3],
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                  color: widget.currentStep >= 4
                      ? isDarkMode
                          ? AppColors.green2
                          : AppColors.green10
                      : isDarkMode
                          ? Colors.white
                          : AppColors.green8,
                  height: 12 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
