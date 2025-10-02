import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';

class CardItem extends StatelessWidget {
  const CardItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.location,
    this.colorTitle = AppColors.primario300,
    this.colorSubtitle = AppColors.grisColor,
    this.cardColor = Colors.white,
    this.height = 100,
    this.fontWeightSubtitle = FontWeight.w400,
    this.fontSizeSubtitle = 14,
    this.opacity = 1,
    this.locationIcon = 'assets/icons/portafolio_mancomunado.svg',
    this.colorFilter,
    this.backgroundColorIcon = AppColors.casiBlanco2,
    this.fontSizeTitle = 18,
    this.alertCircle = true,
    this.radius = 5.5,
  });

  final String title;
  final String subtitle;
  final Function location;
  final Color colorTitle;
  final Color colorSubtitle;
  final double opacity;
  final Color cardColor;
  final double height;
  final FontWeight fontWeightSubtitle;
  final double fontSizeSubtitle;
  final double fontSizeTitle;
  final String locationIcon;
  final ColorFilter? colorFilter;
  final Color? backgroundColorIcon;
  final bool alertCircle;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      padding: const EdgeInsets.only(left: 17, right: 15),
      decoration: BoxDecoration(
        color: cardColor.withOpacity(opacity),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: () {
          location();
        },
        minVerticalPadding: 0,
        contentPadding: EdgeInsetsDirectional.zero,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: backgroundColorIcon,
                      borderRadius: BorderRadius.circular(radius),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        locationIcon,
                        height: 26,
                        width: 26,
                        colorFilter: colorFilter,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: fontSizeTitle,
                            fontWeight: FontWeight.w500,
                            color: colorTitle,
                            height: 21.6 / 18,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        const SizedBox(
                          height: 6,
                        ),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: fontSizeSubtitle,
                            fontWeight: fontWeightSubtitle,
                            color: colorSubtitle,
                            height: 1.2,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              width: 15,
            ),
            alertCircle
                ? SvgPicture.asset(
                    'assets/icons/arrow_right.svg',
                    height: 32,
                    width: 32,
                    colorFilter: const ColorFilter.mode(
                      AppColors.ctaC300,
                      BlendMode.srcIn,
                    ),
                  )
                : SvgPicture.asset(
                    'assets/icons/alert_circle_icon.svg',
                    height: 25,
                    width: 25,
                  ),
          ],
        ),
      ),
    );
  }
}
