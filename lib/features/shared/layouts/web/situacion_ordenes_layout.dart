import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/layouts/web/item_menu.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class SituacionOrdenesLayoutWeb extends ConsumerStatefulWidget {
  const SituacionOrdenesLayoutWeb({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  SituacionOrdenesLayoutWebState createState() =>
      SituacionOrdenesLayoutWebState();
}

class SituacionOrdenesLayoutWebState
    extends ConsumerState<SituacionOrdenesLayoutWeb> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: isDarkMode ? AppColors.backgroundDark : AppColors.white,
          height: 50,
          alignment: Alignment.centerLeft,
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 282 + 316 ,
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 282,
                  child: ItemMenu(
                    activeRoutes: const [
                      '/orden-renta-fija',
                    ],
                    onPress: () {
                      context.go('/orden-renta-fija');
                    },
                    label: 'Consulta de orden Renta fija',
                  ),
                ),
                Expanded(
                  flex: 316,
                  child: ItemMenu(
                    activeRoutes: const [
                      '/orden-renta-variable',
                    ],
                    onPress: () {
                      context.go('/orden-renta-variable');
                    },
                    label: 'Consulta de orden Renta variable',
                  ),
                ),
                // Expanded(
                //   flex: 272,
                //   child: ItemMenu(
                //     activeRoutes: const [],
                //     onPress: () {
                //       context.go('/orden-renta-variable');
                //     },
                //     label: 'Consulta de orden Reporte',
                //   ),
                // ),
              ],
            ),
          ),
        ),
        Expanded(child: widget.child)
      ],
    );
  }
}
