import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_dark_mode.dart';

class AppBarWeb extends ConsumerStatefulWidget implements PreferredSizeWidget {
  const AppBarWeb({
    super.key,
  });

  @override
  final Size preferredSize = const Size(double.infinity, 72);

  @override
  AppBarHomeState createState() => AppBarHomeState();
}

class AppBarHomeState extends ConsumerState<AppBarWeb> {
  String? userName;

  @override
  void initState() {
    super.initState();
    getDetalleUser();
  }

  getDetalleUser() async {
    final detalleUser = await LoginService().getDetalleUsuarioNatural();
    setState(() {
      userName = detalleUser?.nombreCuenta;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return AppBar(
      automaticallyImplyLeading: false,
      flexibleSpace: Container(
        padding: const EdgeInsets.only(
          left: 35,
          right: 24,
        ),
        height: 72,
        color: !isDarkMode ? Colors.white : AppColors.appBarDark,
        child: Row(
          children: [
            SvgPicture.asset(
              isDarkMode
                  ? 'assets/icons/grupo_coril_black.svg'
                  : 'assets/icons/grupo_coril_logo.svg',
              height: 41.32,
              width: 138,
            ),
            const Spacer(),
            const SizedBox(
              width: 24,
            ),
            Row(
              children: [
                // Container(
                //   width: 32,
                //   height: 32,
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.circular(10),
                //     color: isDarkMode
                //         ? AppColors.backgroundDark
                //         : AppColors.casiBlanco2,
                //   ),
                //   child: Center(
                //     child: SvgPicture.asset(
                //       'assets/icons/bell.svg',
                //       height: 20.21,
                //       width: 20.21,
                //       colorFilter: ColorFilter.mode(
                //         isDarkMode
                //             ? AppColors.secundariosSec08
                //             : AppColors.primario300,
                //         BlendMode.srcIn,
                //       ),
                //     ),
                //   ),
                // ),
               
                const SizedBox(
                  width: 14,
                ),
                const SizedBox(
                  width: 70,
                  child: SwitchDarkMode(),
                ),
                const SizedBox(
                  width: 14,
                ),
                Container(
                  constraints: const BoxConstraints(maxWidth: 350),
                  child: Text(
                    '$userName',
                    style: TextStyle(
                      height: 22 / 18,
                      fontWeight: FontWeight.w500,
                      color: !isDarkMode ? AppColors.primario300 : Colors.white,
                    ),
                    softWrap: true,
                  ),
                ),
                const SizedBox(
                  width: 11,
                ),
                SvgPicture.asset(
                  'assets/icons/arrow_down.svg',
                  height: 24,
                  width: 24,
                  colorFilter: ColorFilter.mode(
                    isDarkMode
                        ? AppColors.secundariosSec08
                        : AppColors.primario300,
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
