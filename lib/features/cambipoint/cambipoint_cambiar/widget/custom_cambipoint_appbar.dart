import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CustomCambipointAppBar extends ConsumerWidget
    implements PreferredSizeWidget {
  const CustomCambipointAppBar({
    super.key,
    required this.onBack,
    this.canPop = true,
    required this.text,
  });
  final bool canPop;
  final void Function() onBack;
  final String text;

  @override
  final Size preferredSize = const Size(double.infinity, 62);

  @override
  Widget build(BuildContext context, ref) {
    EdgeInsets safeAreaPadding = MediaQuery.of(context).padding;
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return AppBar(
      toolbarHeight: 62,
      automaticallyImplyLeading: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: isDarkMode ? AppColors.greenBackground : Colors.white,
      flexibleSpace: Container(
        padding: EdgeInsets.only(
          left: 12,
          right: 24,
          top: safeAreaPadding.top,
        ),
        decoration: BoxDecoration(
          border: isDarkMode
              ? null
              : const Border(
                  bottom: BorderSide(color: AppColors.griseslight),
                ),
        ),
        height: 63 + safeAreaPadding.top,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () {
              if (canPop) {
                onBack();
              }
            },
            child: Row(
              children: [
                if (canPop)
                  Container(
                    width: 32,
                    height: 32,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 3, vertical: 2),
                    child: SvgPicture.asset(
                      'assets/icons/arrow_left.svg',
                      height: 16,
                      width: 8,
                      colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.green1
                            : AppColors.greenBackground2,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                if (!canPop) const SizedBox(width: 32),
                Expanded(
                  child: Center(
                    child: Text(
                      text,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                            isDarkMode ? FontWeight.w400 : FontWeight.w500,
                        fontFamily: 'Inter',
                        color: isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 20 / 18,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 34,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
