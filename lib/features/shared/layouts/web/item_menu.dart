import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ItemMenu extends ConsumerWidget {
  const ItemMenu({
    super.key,
    required this.activeRoutes,
    required this.onPress,
    required this.label,
  });

  final List<String> activeRoutes;
  final void Function() onPress;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final route = GoRouterState.of(context).uri.toString();

    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: activeRoutes.contains(route)
            ? AppColors.primario300
            : Colors.transparent,
        border: activeRoutes.contains(route)
            ? const Border(
                bottom: BorderSide(
                  width: 2,
                  color: AppColors.ctaC300,
                ),
              )
            : null,
      ),
      child: TextButton(
        onPressed: onPress,
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: activeRoutes.contains(route)
                ? FontWeight.w500
                : FontWeight.w400,
            color: activeRoutes.contains(route)
                ? AppColors.white
                : isDarkMode
                    ? AppColors.plomo9
                    : AppColors.secundariosSec09,
            height: 1.2,
            leadingDistribution: TextLeadingDistribution.even,
          ),
        ),
      ),
    );
  }
}
