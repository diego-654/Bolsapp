import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/breakpoints.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class SwitchDarkMode extends ConsumerStatefulWidget {
  final String? type;
  const SwitchDarkMode({super.key, this.type});

  @override
  SwitchColorState createState() => SwitchColorState();
}

class SwitchColorState extends ConsumerState<SwitchDarkMode> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;

    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    double padding = screen.width > Breakpoints.mobile ? 3.87 : 5;
    bool isWeb = screen.width > Breakpoints.mobile;
    return MouseRegion(
      cursor: MaterialStateMouseCursor.clickable,
      child: GestureDetector(
        onTap: () async {
          await ref.read(switchProvider.notifier).changeSwitchState();
        },
        child: Container(
          width: isWeb ? 58 : 80,
          height: isWeb ? 32.48 : 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(
              color: isDarkMode
                  ? widget.type == null
                      ? AppColors.backgroundDark
                      : AppColors.green3
                  : widget.type == null
                      ? AppColors.casiBlanco2
                      : AppColors.green6,
            ),
            color: isDarkMode
                ? widget.type == null
                    ? AppColors.backgroundDark
                    : AppColors.green3
                : widget.type == null
                    ? AppColors.casiBlanco2
                    : Colors.white,
          ),
          padding: EdgeInsets.all(padding),
          child: Stack(
            children: [
              AnimatedAlign(
                duration: const Duration(milliseconds: 300),
                alignment:
                    isDarkMode ? Alignment.centerLeft : Alignment.centerRight,
                curve: Curves.decelerate,
                child: Container(
                  height: isWeb ? 24.75 : 32,
                  width: isWeb ? 24.75 : 32,
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? widget.type == null
                            ? AppColors.secundariosSec08
                            : AppColors.green1
                        : widget.type == null
                            ? AppColors.primario300
                            : AppColors.green7,
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
              ),
              Row(
                children: [
                  SizedBox(
                    height: isWeb ? 24.75 : 32,
                    width: isWeb ? 24.75 : 32,
                    child: Center(
                      child: SvgPicture.asset(
                        isDarkMode
                            ? 'assets/icons/moon_solid.svg'
                            : 'assets/icons/moon_outlined.svg',
                        height: isWeb ? 14 : 18,
                        width: isWeb ? 14 : 18,
                        colorFilter: ColorFilter.mode(
                          widget.type == null
                              ? AppColors.primario300
                              : AppColors.green3,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: isWeb ? 24.75 : 32,
                    width: isWeb ? 24.75 : 32,
                    child: Center(
                      child: SvgPicture.asset(
                        isDarkMode
                            ? 'assets/icons/sun_outlined.svg'
                            : 'assets/icons/sun_solid.svg',
                        height: isWeb ? 17 : 22,
                        width: isWeb ? 17 : 22,
                        colorFilter: ColorFilter.mode(
                          widget.type == null
                              ? AppColors.secundariosSec08
                              : AppColors.green1,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
