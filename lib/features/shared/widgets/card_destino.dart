import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardDestino extends ConsumerStatefulWidget {
  const CardDestino({
    super.key,
    required this.action,
    required this.iconDestino,
    required this.textDestino,
  });

  final Function action;
  final String iconDestino;
  final String textDestino;

  @override
  CardDestinoState createState() => CardDestinoState();
}

class CardDestinoState extends ConsumerState<CardDestino> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      constraints: const BoxConstraints(
        maxWidth: 330,
      ),
      height: 57,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: isDarkMode ? AppColors.primariosDarkPri4 : AppColors.white,
        border: Border.all(
          color: isDarkMode
              ? AppColors.primariosLightPri5
              : AppColors.primarioLight,
        ),
      ),
      child: TextButton(
        onPressed: () {
          widget.action();
        },
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.only(left: 16, right: 14),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: isDarkMode
                    ? AppColors.backgroundDark
                    : AppColors.casiBlanco2,
              ),
              child: Center(
                child: SvgPicture.asset(
                  widget.iconDestino,
                  width: 21.6,
                  height: 21.6,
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
              width: 18,
            ),
            Text(
              widget.textDestino,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isDarkMode ? Colors.white : AppColors.primario300,
                height: 19.2 / 16,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
            const Spacer(),
            const SizedBox(
              width: 8,
            ),
            SvgPicture.asset(
              'assets/icons/arrow_right.svg',
              width: 26,
              height: 26,
              colorFilter: const ColorFilter.mode(
                AppColors.ctaC300,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
