import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class AppBarBolsapp extends ConsumerStatefulWidget
    implements PreferredSizeWidget {
  const AppBarBolsapp({super.key, required this.location, this.pop = false});

  final String location;
  final bool pop;

  @override
  final Size preferredSize = const Size(double.infinity, 62);

  @override
  AppBarBolsappState createState() => AppBarBolsappState();
}

class AppBarBolsappState extends ConsumerState<AppBarBolsapp> {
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

    if (tipoUsuario == TipoUsuario.persona) {
      final detalleUser = await LoginService().getDetalleUsuarioNatural();
      setState(() {
        userName = detalleUser?.nombreCuenta;
      });
    } else {
      final detalleUser = await LoginService().getDetalleUsuarioJuridico();
      setState(() {
        userName = detalleUser?.nombreEmpresa;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    EdgeInsets safeAreaPadding = MediaQuery.of(context).padding;
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return AppBar(
      automaticallyImplyLeading: false,
      flexibleSpace: Container(
        padding: EdgeInsets.only(
          left: 12,
          right: 5,
          top: safeAreaPadding.top,
        ),
        height: 62 + safeAreaPadding.top,
        color: isDarkMode ? AppColors.appBarDark : Colors.white,
        child: Row(
          children: [
            Expanded(
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () {
                    if (widget.pop) {
                      context.pop();
                    } else {
                      context.go(widget.location);
                    }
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
                      const SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: SizedBox(
                          child: RichText(
                            overflow: TextOverflow.ellipsis,
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 18,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                                color: isDarkMode
                                    ? Colors.white
                                    : AppColors.primario300,
                              ),
                              children: <TextSpan>[
                                const TextSpan(
                                  text: 'Hola',
                                  style: TextStyle(
                                    height: 28 / 18,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                TextSpan(
                                  text: ', $userName',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    height: 24 / 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(
              width: 20,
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
                //         : AppColors.neutros,
                //   ),
                //   child: Center(
                //     child: SvgPicture.asset(
                //       'assets/icons/bell.svg',
                //       height: 24,
                //       width: 24,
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
                  width: 12,
                ),
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: isDarkMode
                        ? AppColors.backgroundDark
                        : AppColors.neutros,
                  ),
                  child: TextButton(
                    onPressed: () {
                      context.push('/bolsapp-menu');
                    },
                    style: TextButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/icons/tabs/menu-01.svg',
                        height: 24,
                        width: 24,
                        colorFilter: ColorFilter.mode(
                          isDarkMode
                              ? AppColors.secundariosSec08
                              : AppColors.primario300,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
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
