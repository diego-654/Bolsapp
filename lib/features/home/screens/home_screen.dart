import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/home/widgets/app_bar_home.dart';
import 'package:sab_bolsapp/features/home/widgets/bolsapp_dialog.dart';
import 'package:sab_bolsapp/features/home/widgets/medio_dialog.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/card_item.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends ConsumerState<HomeScreen> {
  String? userName;

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      getDetalleUser();
      await ref.read(portafolioProvider.notifier).verifyAccessBolsapp();
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!ref.read(portafolioProvider).bolsappHabilitado) {
          await showDialog<String>(
            context: context,
            builder: (BuildContext context) => const BolsappDialog(),
          );
        }
      });
    });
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
  Widget build(BuildContext context) {
    const double paddingLateral = 15;
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    bool? bolsappHabilitado = ref.watch(portafolioProvider).bolsappHabilitado;
    final nombre = userName;

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/portafolios');
      },
      child: Scaffold(
        appBar: AppBarHome(
          onBack: () {
            context.go('/portafolios');
          },
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          color:
              isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.only(
                    left: paddingLateral,
                    right: paddingLateral,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 27,
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 15),
                            child: SvgPicture.asset(
                              'assets/icons/user_03.svg',
                              height: 48,
                              width: 48,
                              colorFilter: ColorFilter.mode(
                                isDarkMode
                                    ? AppColors.secundariosSec08
                                    : AppColors.primario300,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                          Flexible(
                            child: RichText(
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
                                      height: 22 / 18,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ', $nombre',
                                    style: const TextStyle(
                                      height: 22 / 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '\n¿Que deseas realizar?',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      color: isDarkMode
                                          ? Colors.white
                                          : AppColors.primario300,
                                      height: 21.6 / 18,
                                      leadingDistribution:
                                          TextLeadingDistribution.even,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 34,
                      ),
                      CardItem(
                        title: 'Portafolios',
                        subtitle: 'Accede a tus inversiones y movimientos',
                        locationIcon: 'assets/icons/portafolio_home_icon.svg',
                        colorFilter: ColorFilter.mode(
                            isDarkMode
                                ? AppColors.secundariosSec08
                                : AppColors.primario300,
                            BlendMode.srcIn),
                        location: () {
                          context.go('/dashboard');
                        },
                        cardColor:
                            isDarkMode ? AppColors.cardDark : Colors.white,
                        colorSubtitle:
                            isDarkMode ? Colors.white : AppColors.grisColor,
                        colorTitle:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        backgroundColorIcon: isDarkMode
                            ? AppColors.backgroundDark
                            : AppColors.casiBlanco2,
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      CardItem(
                        title: 'Bolsapp',
                        alertCircle: bolsappHabilitado,
                        backgroundColorIcon: bolsappHabilitado
                            ? isDarkMode
                                ? AppColors.backgroundDark
                                : AppColors.casiBlanco2
                            : AppColors.grisesLightgray05,
                        locationIcon: bolsappHabilitado
                            ? 'assets/icons/bolsapp_icon.svg'
                            : 'assets/icons/bolsapp_inactive_icon.svg',
                        opacity: bolsappHabilitado ? 1 : 0.5,
                        cardColor:
                            isDarkMode ? AppColors.cardDark : Colors.white,
                        colorTitle: bolsappHabilitado
                            ? isDarkMode
                                ? Colors.white
                                : AppColors.primario300
                            : AppColors.grisesLightgray05,
                        colorSubtitle: bolsappHabilitado
                            ? isDarkMode
                                ? Colors.white
                                : AppColors.grisColor
                            : AppColors.grisesLightgray04,
                        subtitle: 'Compra y vende acciones en el mercado local',
                        location: () {
                          if (!bolsappHabilitado) {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return const MedioDialog();
                              },
                            );
                          } else {
                            if (kIsWeb) {
                              ref
                                  .read(portafolioProvider.notifier)
                                  .redirectBolsapp();
                            } else {
                              context.push('/bolsapp-espera');
                            }
                          }
                        },
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      CardItem(
                        title: 'Cambipoint',
                        locationIcon: 'assets/icons/cambix_icon.svg',
                        subtitle: 'Cambio al mejor precio del mercado.',
                        location: () {
                          if (kIsWeb) {
                          } else {
                            context.push('/cambipoint-espera');
                          }
                        },
                        cardColor:
                            !isDarkMode ? Colors.white : AppColors.cardDark,
                        colorSubtitle:
                            !isDarkMode ? AppColors.grisColor : Colors.white,
                        colorTitle:
                            !isDarkMode ? AppColors.primario300 : Colors.white,
                        backgroundColorIcon: isDarkMode
                            ? AppColors.backgroundDark
                            : AppColors.casiBlanco2,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
