import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/shared/constants/constants.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/layouts/web/internal_layout/portafolios_desplegable.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_dark_mode.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_moneda.dart';

class NavbarWeb extends ConsumerStatefulWidget {
  const NavbarWeb({super.key, required this.function});

  final Function function;

  @override
  NavbarWebState createState() => NavbarWebState();
}

class NavbarWebState extends ConsumerState<NavbarWeb> {
  String? userName;

  @override
  void initState() {
    super.initState();
    getDetalleUser();
  }

  getDetalleUser() async {
    final UserStorage? usuario = await AuthService.getUserStorage();

    final tipoUsuario = usuario?.tipoUsuario;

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
  Widget build(
    BuildContext context,
  ) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Row(
      children: [
        Container(
          width: widthSidebarWeb,
          height: 72.5,
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.appBarDark : AppColors.neutrosNEU00,
          ),
          child: Center(
            child: SvgPicture.asset(
              isDarkMode
                  ? 'assets/icons/logo_dashboard_dark.svg'
                  : 'assets/icons/logo_dashboard.svg',
            ),
          ),
        ),
        const Expanded(
          flex: 390,
          child: PortafolioNavbar(),
        ),
        Expanded(
          flex: 746,
          child: Container(
            color: isDarkMode ? AppColors.appBarDark : AppColors.neutrosNEU00,
            padding: const EdgeInsets.symmetric(horizontal: 30),
            height: 72.5,
            child: Row(
              children: [
                Text(
                  'Portafolio en:',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? AppColors.white : AppColors.primario300,
                    height: 1,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                SwitchMoneda(
                  onChange: () {},
                ),
                const Spacer(),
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
                const SwitchDarkMode(),
                const SizedBox(
                  width: 14,
                ),
                Container(
                  constraints: const BoxConstraints(maxWidth: 350),
                  child: Text(
                    userName ?? '',
                    style: TextStyle(
                      fontSize: 16,
                      height: 19.2 / 16,
                      fontWeight: FontWeight.w500,
                      color:
                          isDarkMode ? AppColors.white : AppColors.primario300,
                    ),
                    softWrap: true,
                  ),
                ),
                const SizedBox(
                  width: 11,
                ),
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () {
                      widget.function();
                    },
                    child: SvgPicture.asset(
                      'assets/icons/arrow_down.svg',
                      height: 24,
                      width: 24,
                      colorFilter: ColorFilter.mode(
                        isDarkMode ? AppColors.white : AppColors.primario300,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class PortafolioNavbar extends ConsumerStatefulWidget {
  const PortafolioNavbar({
    super.key,
  });

  @override
  PortafolioNavbarState createState() => PortafolioNavbarState();
}

class PortafolioNavbarState extends ConsumerState<PortafolioNavbar> {
  var overlayController = OverlayPortalController();
  final link = LayerLink();
  Offset offsetDesplegable = const Offset(20, -63);
  GlobalKey key = GlobalKey();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final portafolioState = ref.watch(portafolioProvider);
    final MediaQueryData screen = MediaQuery.of(context);
    double heightSelector = 58;
    double heightDesplegable = 273;

    String locationIcon;

    if (portafolioState.portafolio?.portafolio.trim() ==
        "Portafolio Individual") {
      locationIcon = 'assets/icons/user_03.svg';
    } else if (portafolioState.portafolio?.portafolio.trim() ==
        "Portafolio Empresa") {
      locationIcon = 'assets/icons/building-06.svg';
    } else {
      locationIcon = 'assets/icons/users-01.svg';
    }

    return CompositedTransformTarget(
      link: link,
      child: OverlayPortal(
        controller: overlayController,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: TapRegion(
            onTapInside: (event) {
              setState(() {
                overlayController.toggle();
              });
            },
            child: Container(
              height: 72.5,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color:
                    isDarkMode ? AppColors.appBarDark : AppColors.neutrosNEU00,
                border: Border(
                  right: BorderSide(
                      color: isDarkMode
                          ? AppColors.textNoSeleccionado
                          : AppColors.secundariosSec09,
                      width: 1.0),
                  left: BorderSide(
                      color: isDarkMode
                          ? AppColors.textNoSeleccionado
                          : AppColors.secundariosSec09,
                      width: 1.0),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? AppColors.backgroundDark
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        locationIcon,
                        height: 25,
                        width: 25,
                        colorFilter: ColorFilter.mode(
                          isDarkMode
                              ? AppColors.secundariosSec104
                              : AppColors.ctaC300,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          portafolioState.portafolio?.nombreCuenta ?? '',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? AppColors.secundariosSec104
                                : AppColors.ctaC300,
                            height: 21.6 / 18,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 6,
                        ),
                        FittedBox(
                          child: Text(
                            '${portafolioState.portafolio?.portafolio} - Cod: ${portafolioState.portafolio?.codigoSab}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? AppColors.grisesLightgray05
                                  : AppColors.primario300,
                              height: 1.2,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? AppColors.backgroundDark
                          : AppColors.primario300,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/icons/arrow_down.svg',
                        height: 21,
                        width: 21,
                        colorFilter: ColorFilter.mode(
                          isDarkMode
                              ? AppColors.neutrosInactivo
                              : AppColors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        overlayChildBuilder: (BuildContext context) {
          Offset offset = offsetDesplegable;
          if (key.currentContext != null) {
            RenderBox box = key.currentContext!.findRenderObject() as RenderBox;
            Offset position = box.localToGlobal(Offset.zero);
            double y = position.dy;
            double distanciaBottom =
                screen.size.height - screen.padding.bottom - y - heightSelector;

            if (heightDesplegable + offset.dy > distanciaBottom) {
              offset = Offset(
                  0, distanciaBottom - heightDesplegable - offset.dy - 20);
            }
          }
          return Stack(
            children: [
              GestureDetector(
                onTap: () {
                  if (overlayController.isShowing) {
                    setState(() {
                      overlayController.hide();
                    });
                  }
                },
                child: Container(
                  color: Colors.black.withOpacity(0.5), // Opacidad del 50%
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                ),
              ),
              CompositedTransformFollower(
                link: link,
                targetAnchor: Alignment.bottomLeft,
                offset: offset,
                child: Align(
                  alignment: AlignmentDirectional.topStart,
                  child: TapRegion(
                    onTapOutside: (event) {
                      Future.microtask(() {
                        if (overlayController.isShowing) {
                          setState(() {
                            overlayController.hide();
                          });
                        }
                      });
                    },
                    child: PortafoliosDesplegable(
                      onChange: () {
                        if (overlayController.isShowing) {
                          setState(() {
                            overlayController.hide();
                          });
                        }
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
