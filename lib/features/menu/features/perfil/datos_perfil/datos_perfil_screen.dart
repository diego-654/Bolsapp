import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/models/detalle_usuario_juridico_response.dart';
import 'package:sab_bolsapp/features/external/login/models/detalle_usuario_natural_response.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/external/login/services/login_service.dart';
import 'package:sab_bolsapp/features/external/login/widgets/input_numero_documento.dart';
import 'package:sab_bolsapp/features/external/login/widgets/selector_tipo_documento.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/widgets/datos_dialog.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/widgets/input_info.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class DatosPerfilScreen extends ConsumerStatefulWidget {
  const DatosPerfilScreen({super.key});

  @override
  DatosPerfilScreenState createState() => DatosPerfilScreenState();
}

class DatosPerfilScreenState extends ConsumerState<DatosPerfilScreen> {
  final bool bolsappHabilitado = true;
  DetalleUsuarioNatural? detalleUsuarioNatural;
  DetalleUsuarioJuridico? detalleUsuarioJuridico;
  TipoUsuario? tipoUsuario;

  @override
  void initState() {
    super.initState();
    getDetalleUser();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await showDialog<String>(
        context: context,
        builder: (BuildContext context) => const DatosDialog(),
      );
    });
  }

  getDetalleUser() async {
    final UserStorage? usuario = await AuthService.getUserStorage();
    if (usuario == null) return;

    tipoUsuario = usuario.tipoUsuario;

    if (tipoUsuario == TipoUsuario.persona) {
      final detalleUser = await LoginService().getDetalleUsuarioNatural();
      setState(() {
        detalleUsuarioNatural = detalleUser;
      });
    } else {
      final detalleUser = await LoginService().getDetalleUsuarioJuridico();
      setState(() {
        detalleUsuarioJuridico = detalleUser;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final loginState = ref.watch(loginProvider);

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Datos del Perfil',
        onBack: () {
          context.pop();
        },
      ),
      body: Container(
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
        ),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 32,
                ),
                child: Column(
                  children: [
                    if (tipoUsuario == TipoUsuario.persona) ...[
                      InputInfo(
                        value: detalleUsuarioNatural?.nombreCuenta ?? '',
                        onChanged: (s) {},
                        labelText: 'Nombres y Apellidos',
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      Row(
                        children: [
                          SelectorTipoDocumento(
                            tipoDocumento: loginState.tipoDocumento,
                            onChangedTipoDocumento: (tipoDocumento) {
                              ref
                                  .read(loginProvider.notifier)
                                  .changeTipoDocumento(tipoDocumento);
                            },
                            tiposDocumentos: loginState.tiposDocumentos,
                            readOnly: true,
                          ),
                          const SizedBox(
                            width: 14,
                          ),
                          Expanded(
                            child: InputNumeroDocumento(
                              check: loginState.numeroDocumento.length >= 8,
                              numeroDocumento: loginState.numeroDocumento,
                              onChangedNumeroDocumento: (value) {
                                ref
                                    .read(loginProvider.notifier)
                                    .changeNumeroDocumento(value);
                              },
                              readOnly: true,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      InputInfo(
                        value: detalleUsuarioNatural?.estadoCivil ?? '',
                        onChanged: (s) {},
                        labelText: 'Estado civil',
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      InputInfo(
                        value: detalleUsuarioNatural?.genero ?? '',
                        onChanged: (s) {},
                        labelText: 'Género',
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      InputInfo(
                        value: detalleUsuarioNatural?.fechaNacimiento ?? '',
                        onChanged: (s) {},
                        labelText: 'Fecha de nacimiento',
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: InputInfo(
                              value: detalleUsuarioNatural?.nacionalidad ?? '',
                              onChanged: (s) {},
                              labelText: 'Nacionalidad',
                              readOnly: true,
                            ),
                          ),
                          const SizedBox(
                            width: 16,
                          ),
                          Expanded(
                            child: InputInfo(
                              value:
                                  detalleUsuarioNatural?.paisResidencia ?? '',
                              onChanged: (s) {},
                              labelText: 'País residencia',
                              readOnly: true,
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (tipoUsuario == TipoUsuario.empresa) ...[
                      InputInfo(
                        value: detalleUsuarioJuridico?.nombreEmpresa ?? '',
                        onChanged: (s) {},
                        labelText: 'Razón Social',
                        fontSize: 10,
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      InputInfo(
                        value: detalleUsuarioJuridico?.ruc ?? '',
                        onChanged: (s) {},
                        labelText: 'RUC',
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      InputInfo(
                        value: detalleUsuarioJuridico?.actividadEconomica ?? '',
                        onChanged: (s) {},
                        labelText: 'Actividad económica',
                        fontSize: 10,
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      InputInfo(
                        value: detalleUsuarioJuridico?.direccion ?? '',
                        onChanged: (s) {},
                        labelText: 'Dirección',
                        fontSize: 12,
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: InputInfo(
                              value: detalleUsuarioJuridico?.provincia ?? '',
                              onChanged: (s) {},
                              labelText: 'Provincia',
                              readOnly: true,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(
                            width: 16,
                          ),
                          Expanded(
                            child: InputInfo(
                              value: detalleUsuarioJuridico?.departamento ?? '',
                              onChanged: (s) {},
                              labelText: 'Departamento',
                              readOnly: true,
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(
                      height: 24,
                    ),
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return const DatosDialog();
                          },
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                        ),
                        height: 64,
                        decoration: BoxDecoration(
                            color: isDarkMode
                                ? AppColors.cardDark2
                                : AppColors.neutros,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.ctaC300,
                            )),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/info_circle.svg',
                              height: 25,
                              width: 25,
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            SizedBox(
                              width: 270,
                              child: Text(
                                'Para modificar tus datos, comunícate con tu promotor para mayor seguridad.',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 16.8 / 14,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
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
          ],
        ),
      ),
    );
  }
}
