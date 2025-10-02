import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_dark_mode.dart';

class AppBarCambipoint extends ConsumerStatefulWidget
    implements PreferredSizeWidget {
  const AppBarCambipoint({super.key, this.location = '', this.pop = false});

  final String location;
  final bool pop;

  @override
  final Size preferredSize = const Size(double.infinity, 62);

  @override
  AppBarCambipointState createState() => AppBarCambipointState();
}

class AppBarCambipointState extends ConsumerState<AppBarCambipoint> {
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
          right: 12,
          top: safeAreaPadding.top,
        ),
        height: 62 + safeAreaPadding.top,
        color: isDarkMode ? AppColors.greenBackground : Colors.white,
        child: Row(
          children: [
            if (widget.location != '')
              GestureDetector(
                onTap: () {
                  ref.read(loaderProvider.notifier).dismissCambipointLoader();
                  context.go('/home');
                },
                child: SvgPicture.asset(
                  'assets/icons/chevron-right.svg',
                  height: 34,
                  width: 34,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? Colors.white : AppColors.primario300,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            if (widget.location != '') const SizedBox(width: 10),
            Expanded(
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/icons/cambix_icon.svg',
                    height: 33,
                    width: 47,
                  ),
                  const SizedBox(width: 9.91),
                  SvgPicture.asset(
                    isDarkMode
                        ? 'assets/icons/cambix_text_dark.svg'
                        : 'assets/icons/cambix_text_light.svg',
                    height: 22,
                    width: 126,
                  ),
                ],
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            const SwitchDarkMode(
              type: 'cambipoint',
            ),
          ],
        ),
      ),
    );
  }
}
