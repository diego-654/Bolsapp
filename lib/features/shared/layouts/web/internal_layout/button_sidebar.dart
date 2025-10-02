import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ButtonSidebar extends ConsumerStatefulWidget {
  const ButtonSidebar({
    super.key,
    required this.opcion,
    required this.isActive,
    required this.onPressed,
    required this.pathIcon,
    this.colorIcon = true,
  });

  final String opcion;
  final bool isActive;
  final void Function() onPressed;
  final String pathIcon;
  final bool colorIcon;

  @override
  ButtonSidebarState createState() => ButtonSidebarState();
}

class ButtonSidebarState extends ConsumerState<ButtonSidebar> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return MouseRegion(
      onEnter: (_) => _mouseEnter(true),
      onExit: (_) => _mouseEnter(false),
      child: Row(
        children: [
          Container(
            width: 5,
            height: 52,
            color: widget.isActive
                ? isDarkMode
                    ? AppColors.secundariosSec03
                    : AppColors.ctaC300
                : Colors.transparent,
          ),
          Expanded(
            child: SizedBox(
              height: 52,
              child: TextButton(
                style: TextButton.styleFrom(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(10),
                        topRight: Radius.circular(10)),
                  ),
                  foregroundColor: Colors.blue,
                  // foregroundColor: Colors.red.withOpacity(_isHovered ? 1.0 : 0.2),
                  backgroundColor: (widget.isActive
                      ? isDarkMode
                          ? AppColors.appBarDark
                          : AppColors.buttonSidebar
                      : null),
                ),
                onPressed: widget.onPressed,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(
                      width: 10,
                    ),
                    SvgPicture.asset(widget.pathIcon,
                        width: 24,
                        height: 24,
                        colorFilter: widget.colorIcon
                            ? ColorFilter.mode(
                                widget.isActive
                                    ? AppColors.ctaC300
                                    : isDarkMode
                                        ? AppColors.textNoSeleccionado
                                        : AppColors.primario300,
                                BlendMode.srcIn)
                            : null),
                    const SizedBox(
                      width: 25,
                    ),
                    Text(
                      widget.opcion,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: widget.isActive
                            ? FontWeight.w500
                            : _isHovered
                                ? FontWeight.w500
                                : FontWeight.w400,
                        color: widget.isActive
                            ? isDarkMode
                                ? AppColors.white
                                : AppColors.ctaC300
                            : isDarkMode
                                ? AppColors.plomo9
                                : AppColors.primario300,
                        height: 18 / 15,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _mouseEnter(bool isHovered) {
    setState(() {
      _isHovered = isHovered;
    });
  }
}
