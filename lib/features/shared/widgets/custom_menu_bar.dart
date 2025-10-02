import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CustomMenuBar extends ConsumerWidget implements PreferredSizeWidget {
  const CustomMenuBar({
    super.key,
    required this.onBack,
    required this.text,
  });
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
      backgroundColor: isDarkMode ? AppColors.appBarDark : Colors.white,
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
              onBack();
            },
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/chevron-right.svg',
                  height: 34,
                  width: 34,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? Colors.white : AppColors.primario300,
                    BlendMode.srcIn,
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      text,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        height: 21.6 / 18,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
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
