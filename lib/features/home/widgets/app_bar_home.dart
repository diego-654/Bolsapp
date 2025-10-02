import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_dark_mode.dart';

class AppBarHome extends ConsumerStatefulWidget implements PreferredSizeWidget {
  const AppBarHome({
    super.key,
    required this.onBack,
  });

  final Function onBack;

  @override
  final Size preferredSize = const Size(double.infinity, 62);

  @override
  AppBarHomeState createState() => AppBarHomeState();
}

class AppBarHomeState extends ConsumerState<AppBarHome> {
  String? userName;

  @override
  void initState() {
    super.initState();
    getDetalleUser();
  }

  getDetalleUser() async {
    final UserStorage? usuario = await AuthService.getUserStorage();
    if (usuario == null) return;

    final tipoUsuario = usuario.tipoUsuario;
    final detalleUsuarioNatural =
        await LoginService().getDetalleUsuarioNatural();

    if (tipoUsuario == TipoUsuario.persona) {
      setState(() {
        userName = detalleUsuarioNatural?.nombreCuenta;
      });
    } else {
      final detalleUser = await LoginService().getDetalleUsuarioJuridico();
      setState(() {
        userName =
            detalleUser?.nombreEmpresa ?? detalleUsuarioNatural?.nombreCuenta;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    EdgeInsets safeAreaPadding = MediaQuery.of(context).padding;
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return AppBar(
      automaticallyImplyLeading: false,
      systemOverlayStyle: kIsWeb
          ? null
          : (isDarkMode && Platform.isIOS || !isDarkMode && Platform.isAndroid)
              ? const SystemUiOverlayStyle(
                  statusBarBrightness: Brightness.dark,
                  statusBarIconBrightness: Brightness.dark,
                )
              : const SystemUiOverlayStyle(
                  statusBarBrightness: Brightness.light,
                  statusBarIconBrightness: Brightness.light,
                ),
      flexibleSpace: Container(
        padding: EdgeInsets.only(
          left: 12,
          right: 5,
          top: safeAreaPadding.top,
        ),
        height: 62 + safeAreaPadding.top,
        color: !isDarkMode ? Colors.white : AppColors.appBarDark,
        child: Row(
          children: [
            Expanded(
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () {
                    widget.onBack();
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/chevron-right.svg',
                        height: 34,
                        width: 34,
                        colorFilter: ColorFilter.mode(
                            isDarkMode ? Colors.white : AppColors.primario300,
                            BlendMode.srcIn),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: RichText(
                          overflow: TextOverflow.ellipsis,
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: 18,
                              leadingDistribution: TextLeadingDistribution.even,
                              color: !isDarkMode
                                  ? AppColors.primario300
                                  : Colors.white,
                            ),
                            children: <TextSpan>[
                              const TextSpan(
                                text: 'Hola',
                                style: TextStyle(
                                  height: 22 / 18,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                text: ', $userName',
                                style: const TextStyle(
                                  height: 22 / 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(
              width: 24,
            ),
            Row(
              children: [
                // Container(
                //   width: 42,
                //   height: 42,
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.circular(10),
                //     color: isDarkMode
                //         ? AppColors.backgroundDark
                //         : AppColors.casiBlanco2,
                //   ),
                //   child: Center(
                //     child: SvgPicture.asset('assets/icons/bell.svg',
                //         height: 24,
                //         width: 24,
                //         colorFilter: ColorFilter.mode(
                //             isDarkMode
                //                 ? AppColors.secundariosSec08
                //                 : AppColors.primario300,
                //             BlendMode.srcIn)),
                //   ),
                // ),

                const SizedBox(
                  width: 12,
                ),
                const SwitchDarkMode()
              ],
            ),
          ],
        ),
      ),
    );
  }
}
