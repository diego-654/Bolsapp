import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/models/detalle_usuario_natural_response.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class PerfilScreen extends ConsumerStatefulWidget {
  const PerfilScreen({super.key});

  @override
  PerfilScreenState createState() => PerfilScreenState();
}

class PerfilScreenState extends ConsumerState<PerfilScreen> {
  DetalleUsuarioNatural? userData;
  @override
  void initState() {
    super.initState();
    Future.microtask(() {});
    getDetalleUser();
  }

  getDetalleUser() async {
    final detalleUser = await LoginService().getDetalleUsuarioNatural();

    setState(() {
      userData = detalleUser;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Scaffold(
      appBar: CustomMenuBar(
        onBack: () {
          context.pop();
        },
        text: 'Mi Perfil',
      ),
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                left: 24,
                right: 24,
                top: 34,
              ),
              child: Column(
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: isDarkMode
                          ? AppColors.backgroundDark
                          : AppColors.casiBlanco2,
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/icons/user_03.svg',
                        height: 32,
                        width: 32,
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
                    height: 19,
                  ),
                  Text(
                    userData?.nombreCuenta ?? '',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 21.6 / 18,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 47,
                  ),
                  _ItemPerfil(
                    text: 'Datos de perfil',
                    primerIcon: 'assets/icons/perfil/user_perfil.svg',
                    segundoIcon: 'assets/icons/perfil/arrow_right.svg',
                    location: () {
                      context.push('/perfil/datos');
                    },
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  _ItemPerfil(
                    text: userData?.telefono ?? '',
                    primerIcon: 'assets/icons/perfil/celular_perfil.svg',
                    segundoIcon: 'assets/icons/perfil/edit_perfil.svg',
                    location: () {
                      context.push('/perfil/cambiar-celular/form');
                    },
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  _ItemPerfil(
                    text: userData?.email ?? '',
                    primerIcon: 'assets/icons/perfil/correo_perfil.svg',
                    segundoIcon: 'assets/icons/perfil/edit_perfil.svg',
                    location: () {
                      context.push('/perfil/cambiar-correo/form');
                    },
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  _ItemPerfil(
                    text: 'Cambiar contraseña',
                    primerIcon: 'assets/icons/perfil/contra_perfil.svg',
                    segundoIcon: 'assets/icons/perfil/arrow_right.svg',
                    location: () {
                      context.push('/perfil/cambiar-contra/form');
                    },
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  _ItemPerfil(
                    text: 'Términos y condiciones',
                    primerIcon: 'assets/icons/perfil/file_perfil.svg',
                    segundoIcon: 'assets/icons/perfil/arrow_right.svg',
                    location: () {
                      context.push('/perfil/term-cond');
                    },
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  _ItemPerfil(
                    text: 'Cerrar sesión',
                    primerIcon: 'assets/icons/perfil/cerrar_perfil.svg',
                    location: () {
                      AuthService.logout();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemPerfil extends ConsumerWidget {
  const _ItemPerfil({
    required this.text,
    required this.primerIcon,
    this.segundoIcon,
    required this.location,
  });

  final String text;
  final String primerIcon;
  final String? segundoIcon;
  final Function location;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          location();
        },
        child: Container(
            alignment: AlignmentDirectional.topCenter,
            height: 38,
            constraints: const BoxConstraints(
              maxWidth: 366,
            ),
            width: double.infinity,
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppColors.primarioLight,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      primerIcon,
                      height: 24,
                      width: 24,
                      colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.secundariosSec08
                            : AppColors.primarioLight,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    Text(
                      text,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
                if (segundoIcon != null)
                  SvgPicture.asset(
                    segundoIcon!,
                    height: 24,
                    width: 24,
                  ),
              ],
            )),
      ),
    );
  }
}
